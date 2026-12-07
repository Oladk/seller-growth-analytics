-- Notebook 01. Une ligne par commande, avec ce qu'il faut pour contrôler les dates et rapprocher les paiements.
-- Le traitement (dédoublonnage, statuts, sommes par commande) est déjà fait dans marts.fct_orders.
SELECT
    order_id,
    order_status,
    is_valid_order,
    purchased_at,
    purchase_month,
    approved_at,
    shipped_at,
    delivered_at,
    n_items,
    items_value,
    freight_value,
    paid_value,
    n_payments,
    main_payment_type,
    max_installments
FROM marts.fct_orders
ORDER BY order_id;
