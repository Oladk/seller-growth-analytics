-- Une ligne par commande. Ajoute les indicateurs utilisés dans toutes les analyses.
CREATE OR REPLACE VIEW staging.stg_orders AS
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp                          AS purchased_at,
    order_approved_at                                 AS approved_at,
    order_delivered_carrier_date                      AS shipped_at,
    order_delivered_customer_date                     AS delivered_at,
    order_estimated_delivery_date                     AS estimated_delivery_at,
    CAST(DATE_TRUNC('month', order_purchase_timestamp) AS DATE) AS purchase_month,
    -- les commandes annulées ou indisponibles ne rapportent jamais de chiffre d'affaires
    order_status NOT IN ('canceled', 'unavailable')   AS is_valid_order,
    order_status = 'delivered' AND order_delivered_customer_date IS NOT NULL AS is_delivered
FROM raw.orders;
