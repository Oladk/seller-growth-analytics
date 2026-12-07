-- Notebook 03. Les produits vendus par chaque vendeur signé dans ses 90 premiers jours,
-- avec la qualité de la fiche produit (photos, longueur de la description).
SELECT
    f.seller_id,
    i.order_id,
    i.product_id,
    i.price,
    i.purchased_at,
    pr.photos_qty,
    pr.description_length
FROM marts.fct_seller_funnel AS f
JOIN marts.fct_order_items AS i USING (seller_id)
LEFT JOIN staging.stg_products AS pr USING (product_id)
WHERE f.is_won
  AND i.is_valid_order
  AND i.purchased_at <= f.won_at + INTERVAL 90 DAY
ORDER BY f.seller_id, i.order_id, i.product_id;
