-- Q4. Payment methods side by side: volume, ticket, installments and time to approval.
-- Approval time matters for cash flow and for how fast the seller can ship.
SELECT
    o.main_payment_type                                             AS payment_type,
    COUNT(*)                                                        AS orders,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)             AS share_of_orders_pct,
    ROUND(AVG(o.items_value + o.freight_value), 2)                 AS avg_order_value,
    ROUND(100.0 * AVG(CASE WHEN o.max_installments > 1 THEN 1 ELSE 0 END), 1) AS paid_in_installments_pct,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY o.approval_hours)  AS median_hours_to_approval,
    PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY o.approval_hours)  AS p90_hours_to_approval
FROM marts.fct_orders AS o, staging.params AS p
WHERE o.is_valid_order AND o.main_payment_type IS NOT NULL
  AND o.purchase_month >= p.period_start AND o.purchase_month < p.period_end
GROUP BY o.main_payment_type
ORDER BY orders DESC, payment_type;
