-- One row per item in an order. An order with 3 items has 3 rows.
CREATE OR REPLACE VIEW staging.stg_order_items AS
SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
FROM raw.order_items;
