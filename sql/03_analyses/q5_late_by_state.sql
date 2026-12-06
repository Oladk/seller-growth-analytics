-- Q5. Where are late deliveries concentrated? Customer state, states with 1,000+ delivered orders.
SELECT
    customer_state,
    COUNT(*)                                                     AS delivered_orders,
    ROUND(AVG(delivery_days), 1)                                 AS avg_delivery_days,
    ROUND(100.0 * AVG(CASE WHEN is_late THEN 1 ELSE 0 END), 1)   AS late_pct
FROM marts.fct_orders AS o, staging.params AS p
WHERE is_delivered AND purchase_month >= p.period_start AND purchase_month < p.period_end
GROUP BY customer_state
HAVING COUNT(*) >= 1000
ORDER BY late_pct DESC, customer_state;
