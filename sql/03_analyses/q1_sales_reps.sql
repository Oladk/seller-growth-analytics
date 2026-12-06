-- Q1. Sales reps: how many contracts each closed, and how many of those sellers really sold.
-- Lead-level data has no rep assigned before the contract, so a rep's "win rate" cannot be computed.
-- Small numbers per rep: read as a conversation starter, not a ranking.
SELECT
    sr_id,
    COUNT(*)                                                           AS contracts,
    COUNT(*) FILTER (WHERE window_90_observed)                         AS contracts_observed_90d,
    COUNT(*) FILTER (WHERE window_90_observed AND days_to_first_sale <= 90) AS sold_within_90d,
    ROUND(100.0 * COUNT(*) FILTER (WHERE window_90_observed AND days_to_first_sale <= 90)
          / NULLIF(COUNT(*) FILTER (WHERE window_90_observed), 0), 1) AS activation_90d_pct,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY days_to_close)        AS median_days_to_close
FROM marts.fct_seller_funnel
WHERE is_won
GROUP BY sr_id
ORDER BY contracts DESC, sr_id;   -- sr_id breaks ties, so the order is the same on every run
