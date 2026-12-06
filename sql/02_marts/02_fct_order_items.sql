-- FACT: one row per item sold. This is the grain for anything "per seller".
CREATE OR REPLACE TABLE marts.fct_order_items AS
SELECT
    i.order_id,
    i.order_item_id,
    i.seller_id,
    i.product_id,
    p.category,
    o.customer_unique_id,
    o.purchased_at,
    o.purchase_month,
    o.order_status,
    o.is_valid_order,
    i.price,
    i.freight_value
FROM staging.stg_order_items AS i
JOIN marts.fct_orders AS o USING (order_id)
LEFT JOIN staging.stg_products AS p USING (product_id);
