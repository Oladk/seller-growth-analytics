-- DIMENSION : une ligne par vendeur, avec son historique de ventes et, si disponible, son canal d'acquisition.
CREATE OR REPLACE TABLE marts.dim_seller AS
WITH sales AS (
    SELECT
        seller_id,
        MIN(purchased_at)            AS first_sale_at,
        MAX(purchased_at)            AS last_sale_at,
        COUNT(DISTINCT order_id)     AS n_orders,
        SUM(price)                   AS gmv
    FROM marts.fct_order_items
    WHERE is_valid_order
    GROUP BY seller_id
)
SELECT
    s.seller_id,
    s.seller_state,
    s.seller_city,
    d.seller_id IS NOT NULL      AS acquired_through_funnel,
    d.won_at,
    m.origin                     AS acquisition_origin,
    d.business_segment,
    d.lead_type,
    sa.first_sale_at,
    sa.last_sale_at,
    COALESCE(sa.n_orders, 0)     AS n_orders,
    COALESCE(sa.gmv, 0)          AS gmv
FROM staging.stg_sellers AS s
LEFT JOIN sales AS sa USING (seller_id)
LEFT JOIN staging.stg_closed_deals AS d USING (seller_id)
LEFT JOIN staging.stg_mql AS m USING (mql_id);
