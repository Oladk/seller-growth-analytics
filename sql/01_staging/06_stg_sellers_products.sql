CREATE OR REPLACE VIEW staging.stg_sellers AS
SELECT seller_id, seller_city, seller_state
FROM raw.sellers;

CREATE OR REPLACE VIEW staging.stg_products AS
SELECT
    p.product_id,
    COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category
FROM raw.products AS p
LEFT JOIN raw.category_translation AS t USING (product_category_name);
