-- Q2. Activation: share of signed sellers who made a first sale within 30, 60 and 90 days.
-- Each rate only uses sellers whose window is fully covered by the data.
WITH signed AS (
    SELECT *
    FROM marts.fct_seller_funnel
    WHERE is_won
)
SELECT
    window_days,
    sellers_observed,
    activated,
    ROUND(100.0 * activated / sellers_observed, 1) AS activation_pct
FROM (
    SELECT 30 AS window_days,
           COUNT(*) FILTER (WHERE window_30_observed) AS sellers_observed,
           COUNT(*) FILTER (WHERE window_30_observed AND days_to_first_sale <= 30) AS activated
    FROM signed
    UNION ALL
    SELECT 60,
           COUNT(*) FILTER (WHERE window_60_observed),
           COUNT(*) FILTER (WHERE window_60_observed AND days_to_first_sale <= 60)
    FROM signed
    UNION ALL
    SELECT 90,
           COUNT(*) FILTER (WHERE window_90_observed),
           COUNT(*) FILTER (WHERE window_90_observed AND days_to_first_sale <= 90)
    FROM signed
)
ORDER BY window_days;
