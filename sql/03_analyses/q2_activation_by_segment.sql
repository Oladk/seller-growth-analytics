-- Q2. 90-day activation by acquisition channel, business segment and lead type.
-- Lead quality is judged on activation, not only on signature.
WITH observed AS (
    SELECT
        *,
        CASE WHEN days_to_first_sale <= 90 THEN 1 ELSE 0 END AS activated_90d
    FROM marts.fct_seller_funnel
    WHERE is_won AND window_90_observed
)
SELECT 'origin' AS dimension, origin AS value, COUNT(*) AS sellers, SUM(activated_90d) AS activated,
       ROUND(100.0 * SUM(activated_90d) / COUNT(*), 1) AS activation_90d_pct
FROM observed GROUP BY origin
UNION ALL
SELECT 'business_segment', business_segment, COUNT(*), SUM(activated_90d),
       ROUND(100.0 * SUM(activated_90d) / COUNT(*), 1)
FROM observed GROUP BY business_segment
UNION ALL
SELECT 'lead_type', lead_type, COUNT(*), SUM(activated_90d),
       ROUND(100.0 * SUM(activated_90d) / COUNT(*), 1)
FROM observed GROUP BY lead_type
ORDER BY dimension, sellers DESC, value;
