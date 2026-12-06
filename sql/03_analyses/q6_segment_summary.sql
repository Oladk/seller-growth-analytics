-- Q6. Segment sizes and weight in GMV. Built on top of q6_seller_rfm.sql (loaded as a view).
SELECT
    segment,
    COUNT(*)                                                         AS sellers,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)              AS share_of_sellers_pct,
    ROUND(100.0 * SUM(monetary) / SUM(SUM(monetary)) OVER (), 1)    AS share_of_gmv_pct,
    MEDIAN(recency_days)                                             AS median_days_since_last_sale,
    MEDIAN(frequency)                                                AS median_orders,
    ROUND(MEDIAN(monetary), 0)                                       AS median_gmv
FROM seller_rfm
GROUP BY segment
ORDER BY segment;
