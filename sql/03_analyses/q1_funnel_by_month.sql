-- Q1. Leads and conversion by month of first contact.
-- Recent cohorts have had less time to close, so their conversion is a floor.
SELECT
    contact_month,
    COUNT(*)                                                     AS leads,
    COUNT(*) FILTER (WHERE is_won)                               AS contracts,
    ROUND(100.0 * COUNT(*) FILTER (WHERE is_won) / COUNT(*), 1)  AS conversion_pct
FROM marts.fct_seller_funnel
GROUP BY contact_month
ORDER BY contact_month;
