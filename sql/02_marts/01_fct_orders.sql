-- FAIT : une ligne par commande, avec valeur, paiement, livraison et avis au même endroit.
-- Articles et paiements sont agrégés par commande AVANT la jointure : rien n'est compté deux fois.
CREATE SCHEMA IF NOT EXISTS marts;

CREATE OR REPLACE TABLE marts.fct_orders AS
WITH items AS (
    SELECT
        order_id,
        COUNT(*)                   AS n_items,
        COUNT(DISTINCT seller_id)  AS n_sellers,
        SUM(price)                 AS items_value,
        SUM(freight_value)         AS freight_value
    FROM staging.stg_order_items
    GROUP BY order_id
),
payments AS (
    SELECT
        order_id,
        COUNT(*)              AS n_payments,
        SUM(payment_value)    AS paid_value,
        MAX(installments)     AS max_installments
    FROM staging.stg_payments
    GROUP BY order_id
),
main_payment AS (
    -- le moyen de paiement qui a couvert la plus grande part de la commande
    SELECT order_id, payment_type AS main_payment_type
    FROM (
        SELECT order_id, payment_type,
               ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY payment_value DESC, payment_sequential) AS rn
        FROM staging.stg_payments
    )
    WHERE rn = 1
)
SELECT
    o.order_id,
    c.customer_unique_id,
    c.customer_state,
    o.order_status,
    o.is_valid_order,
    o.is_delivered,
    o.purchased_at,
    o.purchase_month,
    o.approved_at,
    o.shipped_at,
    o.delivered_at,
    o.estimated_delivery_at,
    COALESCE(i.n_items, 0)            AS n_items,
    i.n_sellers,
    COALESCE(i.items_value, 0)        AS items_value,
    COALESCE(i.freight_value, 0)      AS freight_value,
    p.paid_value,
    p.n_payments,
    p.max_installments,
    mp.main_payment_type,
    r.review_score,
    DATE_DIFF('hour', o.purchased_at, o.approved_at)                   AS approval_hours,
    DATE_DIFF('day', o.purchased_at, o.delivered_at)                   AS delivery_days,
    -- positif = livré après la date promise au client
    DATE_DIFF('day', CAST(o.estimated_delivery_at AS DATE), CAST(o.delivered_at AS DATE)) AS delay_days,
    CAST(o.delivered_at AS DATE) > CAST(o.estimated_delivery_at AS DATE) AS is_late,
    -- 1 pour la première commande du client, 2 pour la deuxième, etc.
    ROW_NUMBER() OVER (PARTITION BY c.customer_unique_id ORDER BY o.purchased_at, o.order_id) AS customer_order_number
FROM staging.stg_orders AS o
JOIN staging.stg_customers AS c USING (customer_id)
LEFT JOIN items        AS i  USING (order_id)
LEFT JOIN payments     AS p  USING (order_id)
LEFT JOIN main_payment AS mp USING (order_id)
LEFT JOIN staging.stg_reviews AS r USING (order_id);
