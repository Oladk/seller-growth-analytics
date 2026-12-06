-- Headline KPIs for the analysis window (2017-01 to 2018-08).
SELECT
    COUNT(*)                                           AS valid_orders,
    ROUND(SUM(items_value), 0)                         AS gmv,
    ROUND(SUM(items_value) / COUNT(*), 2)              AS avg_basket,
    COUNT(DISTINCT customer_unique_id)                 AS buyers,
    (SELECT COUNT(DISTINCT seller_id) FROM marts.fct_order_items, staging.params AS p
      WHERE is_valid_order AND purchase_month >= p.period_start AND purchase_month < p.period_end) AS active_sellers,
    ROUND(100.0 * AVG(CASE WHEN is_late THEN 1 ELSE 0 END) FILTER (WHERE is_delivered), 1) AS late_delivery_pct,
    ROUND(AVG(review_score), 2)                        AS avg_review
FROM marts.fct_orders AS o, staging.params AS p
WHERE is_valid_order AND purchase_month >= p.period_start AND purchase_month < p.period_end;
