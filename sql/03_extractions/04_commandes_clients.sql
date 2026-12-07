-- Notebook 04. Une ligne par commande valide, avec les deux clés client (pour montrer le piège de customer_id),
-- la note de l'avis, le retard et la catégorie principale de la commande.
SELECT
    o.order_id,
    c.customer_id,
    o.customer_unique_id,
    o.purchased_at,
    o.review_score,
    o.is_late,
    (SELECT i.category
     FROM marts.fct_order_items AS i
     WHERE i.order_id = o.order_id
     ORDER BY i.price DESC, i.order_item_id
     LIMIT 1)                  AS main_category       -- catégorie de l'article le plus cher
FROM marts.fct_orders AS o
JOIN staging.stg_orders AS so USING (order_id)
JOIN staging.stg_customers AS c ON c.customer_id = so.customer_id
WHERE o.is_valid_order
ORDER BY o.order_id;
