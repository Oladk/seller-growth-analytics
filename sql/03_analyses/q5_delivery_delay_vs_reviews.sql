-- Q5. Does late delivery hurt the review score?
SELECT
    CASE
        WHEN delay_days <= 0  THEN '1) on time or early'
        WHEN delay_days <= 3  THEN '2) 1-3 days late'
        WHEN delay_days <= 7  THEN '3) 4-7 days late'
        WHEN delay_days <= 14 THEN '4) 8-14 days late'
        ELSE                       '5) 15+ days late'
    END                                                               AS delivery,
    COUNT(*)                                                          AS orders,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)               AS share_of_orders_pct,
    ROUND(AVG(review_score), 2)                                       AS avg_review,
    ROUND(100.0 * AVG(CASE WHEN review_score <= 2 THEN 1 ELSE 0 END), 1) AS bad_review_pct
FROM marts.fct_orders AS o, staging.params AS p
WHERE is_delivered AND review_score IS NOT NULL
  AND purchase_month >= p.period_start AND purchase_month < p.period_end
GROUP BY 1
ORDER BY 1;
