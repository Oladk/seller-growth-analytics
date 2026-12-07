-- DIMENSION : une ligne par client réel (customer_unique_id).
CREATE OR REPLACE TABLE marts.dim_customer AS
SELECT
    customer_unique_id,
    ARG_MIN(customer_state, purchased_at)          AS customer_state,
    MIN(purchased_at)                              AS first_purchase_at,
    COUNT(*) FILTER (WHERE is_valid_order)         AS n_valid_orders
FROM marts.fct_orders
GROUP BY customer_unique_id;
