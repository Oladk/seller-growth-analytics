-- Q3. How many customers ever buy a second time? Shown both ways, to make the trap visible:
-- counting customer_id (wrong, it changes at every order) vs customer_unique_id (the real person).
SELECT
    'customer_unique_id (correct)' AS customer_key,
    COUNT(*)                                                             AS customers,
    COUNT(*) FILTER (WHERE n_valid_orders >= 2)                          AS repeat_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE n_valid_orders >= 2) / COUNT(*), 2) AS repeat_pct
FROM marts.dim_customer
WHERE n_valid_orders >= 1
UNION ALL
SELECT
    'customer_id (wrong)',
    COUNT(*),
    COUNT(*) FILTER (WHERE n >= 2),
    ROUND(100.0 * COUNT(*) FILTER (WHERE n >= 2) / COUNT(*), 2)
FROM (
    SELECT o.customer_id, COUNT(*) AS n
    FROM staging.stg_orders AS o
    WHERE o.is_valid_order
    GROUP BY o.customer_id
);
