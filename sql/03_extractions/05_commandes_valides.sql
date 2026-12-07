-- Notebook 05. Une ligne par commande valide de la fenêtre d'analyse (janvier 2017 à août 2018).
SELECT
    o.order_id,
    o.customer_unique_id,
    o.purchase_month,
    o.items_value,
    o.freight_value,
    o.main_payment_type,
    o.max_installments,
    o.approval_hours
FROM marts.fct_orders AS o, staging.params AS p
WHERE o.is_valid_order
  AND o.purchase_month >= p.period_start AND o.purchase_month < p.period_end
ORDER BY o.order_id;
