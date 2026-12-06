-- Q2. How many signed sellers can we follow in the order data at all?
-- The order data is a public sample, so a signed seller can be missing from it.
SELECT
    COUNT(*)                                                                                  AS signed_sellers,
    COUNT(*) FILTER (WHERE seller_id IN (SELECT seller_id FROM marts.fct_order_items))       AS in_order_data,
    COUNT(*) FILTER (WHERE first_sale_at IS NOT NULL)                                         AS with_a_valid_sale
FROM marts.fct_seller_funnel
WHERE is_won;
