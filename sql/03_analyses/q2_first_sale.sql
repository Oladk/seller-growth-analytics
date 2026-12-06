-- Q2. First sale of each seller (ROW_NUMBER), the event that defines activation.
WITH ranked_sales AS (
    SELECT
        seller_id,
        order_id,
        purchased_at,
        ROW_NUMBER() OVER (PARTITION BY seller_id ORDER BY purchased_at, order_id) AS sale_rank
    FROM marts.fct_order_items
    WHERE is_valid_order
)
SELECT seller_id, order_id AS first_order_id, purchased_at AS first_sale_at
FROM ranked_sales
WHERE sale_rank = 1
ORDER BY seller_id;
