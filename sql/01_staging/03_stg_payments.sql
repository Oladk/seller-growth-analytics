-- Une ligne par paiement. Une commande peut être payée avec plusieurs moyens de paiement
-- (par exemple un bon d'achat plus une carte), d'où payment_sequential.
CREATE OR REPLACE VIEW staging.stg_payments AS
SELECT
    order_id,
    payment_sequential,
    payment_type,
    -- 1 = payé en une fois. Le paiement en plusieurs fois est courant sur les cartes bancaires au Brésil.
    GREATEST(payment_installments, 1) AS installments,
    payment_value
FROM raw.order_payments
WHERE payment_type <> 'not_defined';   -- 3 lignes sans type ni montant, voir le journal des problèmes de données
