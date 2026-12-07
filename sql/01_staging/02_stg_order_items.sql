-- Une ligne par article d'une commande. Une commande de 3 articles a 3 lignes.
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
