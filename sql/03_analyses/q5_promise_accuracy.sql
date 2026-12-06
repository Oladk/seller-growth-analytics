-- Q5. Delivery promise: how far is the promised date from the real one, month by month?
SELECT
    purchase_month,
    COUNT(*)                                                                   AS delivered_orders,
    ROUND(AVG(DATE_DIFF('day', purchased_at, estimated_delivery_at)), 1)       AS avg_promised_days,
    ROUND(AVG(delivery_days), 1)                                               AS avg_actual_days,
    ROUND(100.0 * AVG(CASE WHEN is_late THEN 1 ELSE 0 END), 1)                 AS late_pct
FROM marts.fct_orders AS o, staging.params AS p
WHERE is_delivered AND purchase_month >= p.period_start AND purchase_month < p.period_end
GROUP BY purchase_month
ORDER BY purchase_month;
