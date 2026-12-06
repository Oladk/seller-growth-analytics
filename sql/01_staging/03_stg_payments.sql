-- One row per payment. An order can be paid in several parts
-- (for example a voucher plus a card), hence payment_sequential.
CREATE OR REPLACE VIEW staging.stg_payments AS
SELECT
    order_id,
    payment_sequential,
    payment_type,
    -- 1 means paid at once. Installments are common on Brazilian credit cards.
    GREATEST(payment_installments, 1) AS installments,
    payment_value
FROM raw.order_payments
WHERE payment_type <> 'not_defined';   -- 3 rows with no type and no value, see data issues log
