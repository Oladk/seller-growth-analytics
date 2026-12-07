-- FAIT : une ligne par paiement, avec le contexte de la commande utile au mix des paiements.
CREATE OR REPLACE TABLE marts.fct_payments AS
SELECT
    p.order_id,
    p.payment_sequential,
    p.payment_type,
    p.installments,
    p.payment_value,
    o.purchase_month,
    o.is_valid_order,
    o.approval_hours
FROM staging.stg_payments AS p
JOIN marts.fct_orders AS o USING (order_id);
