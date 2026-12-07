-- Notebook 06. Une ligne par commande livrée, avec les étapes de la livraison :
-- approbation du paiement, remise au transporteur (et date limite fixée au vendeur), livraison, date promise.
WITH items AS (
    SELECT
        order_id,
        MAX(shipping_limit_date)   AS shipping_limit_at,     -- date limite de remise au transporteur
        ARG_MIN(seller_id, order_item_id) AS seller_id,   -- vendeur du premier article (une commande peut en avoir plusieurs)
        COUNT(DISTINCT seller_id)  AS n_sellers
    FROM staging.stg_order_items
    GROUP BY order_id
)
SELECT
    o.order_id,
    o.purchased_at,
    o.purchase_month,
    o.approved_at,
    o.shipped_at,
    it.shipping_limit_at,
    o.delivered_at,
    o.estimated_delivery_at,
    o.delay_days,
    o.is_late,
    o.review_score,
    o.customer_unique_id,
    o.customer_order_number,
    o.customer_state,
    s.seller_state,
    it.n_sellers
FROM marts.fct_orders AS o
JOIN items AS it USING (order_id)
JOIN staging.stg_sellers AS s ON s.seller_id = it.seller_id
WHERE o.is_valid_order
  AND o.is_delivered
  AND o.delivered_at IS NOT NULL
ORDER BY o.order_id;
