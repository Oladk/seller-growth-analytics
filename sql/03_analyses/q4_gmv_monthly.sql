-- Q4. Monthly GMV, orders and average basket, with month-on-month change (LAG).
-- GMV = price of items in valid orders, freight excluded (freight is shown separately).
WITH monthly AS (
    SELECT
        o.purchase_month,
        COUNT(*)                     AS orders,
        SUM(o.items_value)           AS gmv,
        SUM(o.freight_value)         AS freight,
        COUNT(DISTINCT o.customer_unique_id) AS buyers
    FROM marts.fct_orders AS o, staging.params AS p
    WHERE o.is_valid_order AND o.purchase_month >= p.period_start AND o.purchase_month < p.period_end
    GROUP BY o.purchase_month
)
SELECT
    purchase_month,
    orders,
    buyers,
    ROUND(gmv, 0)                                                     AS gmv,
    ROUND(gmv / orders, 2)                                            AS avg_basket,
    ROUND(100.0 * freight / (gmv + freight), 1)                       AS freight_share_pct,
    ROUND(100.0 * (gmv / LAG(gmv) OVER (ORDER BY purchase_month) - 1), 1) AS gmv_mom_pct
FROM monthly
ORDER BY purchase_month;
