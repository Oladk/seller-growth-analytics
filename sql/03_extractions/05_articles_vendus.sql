-- Notebook 05. Une ligne par article vendu (commandes valides de la fenêtre d'analyse) : qui vend quoi, et quand.
SELECT
    i.order_id,
    i.seller_id,
    i.category,
    i.purchase_month,
    i.price
FROM marts.fct_order_items AS i, staging.params AS p
WHERE i.is_valid_order
  AND i.purchase_month >= p.period_start AND i.purchase_month < p.period_end
ORDER BY i.order_id, i.seller_id, i.price;
