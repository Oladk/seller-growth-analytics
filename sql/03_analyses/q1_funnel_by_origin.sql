-- Q1. Lead to contract conversion by acquisition channel, with time to close.
-- Only leads first contacted from January 2018: contracts are recorded from December 2017,
-- so 2017 leads that signed earlier are missing and would make 2017 conversion look far too low
-- (see q1_funnel_by_month.sql).
SELECT
    origin,
    COUNT(*)                                                         AS leads,
    COUNT(*) FILTER (WHERE is_won)                                   AS contracts,
    ROUND(100.0 * COUNT(*) FILTER (WHERE is_won) / COUNT(*), 1)      AS conversion_pct,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_to_close)      AS median_days_to_close
FROM marts.fct_seller_funnel
WHERE contact_month >= DATE '2018-01-01'
GROUP BY origin
ORDER BY contracts DESC, origin;
