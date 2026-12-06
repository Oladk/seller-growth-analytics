-- Q0. Do payments match what was sold? (LEFT JOIN + HAVING)
-- Items are summed per order and compared with the payments of that order.
-- The LEFT JOIN keeps orders that have no payment at all.
WITH paid AS (
    SELECT order_id, SUM(payment_value) AS amount_paid
    FROM staging.stg_payments
    GROUP BY order_id
)
SELECT
    i.order_id,
    SUM(i.price + i.freight_value)                                   AS amount_due,
    COALESCE(MAX(p.amount_paid), 0)                                  AS amount_paid,
    COALESCE(MAX(p.amount_paid), 0) - SUM(i.price + i.freight_value) AS gap
FROM staging.stg_order_items AS i
LEFT JOIN paid AS p USING (order_id)
GROUP BY i.order_id
HAVING ABS(COALESCE(MAX(p.amount_paid), 0) - SUM(i.price + i.freight_value)) > 1   -- tolerance: 1 BRL
ORDER BY ABS(gap) DESC, i.order_id;
