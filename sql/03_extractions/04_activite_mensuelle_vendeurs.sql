-- Notebook 04. Activité de chaque vendeur, mois par mois (une ligne par vendeur et par mois avec au moins une vente).
SELECT
    i.seller_id,
    i.purchase_month,
    COUNT(DISTINCT i.order_id) AS orders,
    SUM(i.price)               AS gmv
FROM marts.fct_order_items AS i, staging.params AS p
WHERE i.is_valid_order
  AND i.purchase_month >= p.period_start AND i.purchase_month < p.period_end
GROUP BY i.seller_id, i.purchase_month
ORDER BY i.seller_id, i.purchase_month;
