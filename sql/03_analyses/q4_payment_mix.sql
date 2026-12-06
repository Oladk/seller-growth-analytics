-- Q4. Payment mix: share of payment value by method and by quarter.
WITH by_quarter AS (
    SELECT
        CAST(DATE_TRUNC('quarter', f.purchase_month) AS DATE) AS quarter,
        f.payment_type,
        SUM(f.payment_value)                                  AS paid_value
    FROM marts.fct_payments AS f, staging.params AS p
    WHERE f.is_valid_order AND f.purchase_month >= p.period_start AND f.purchase_month < p.period_end
    GROUP BY 1, 2
)
SELECT
    quarter,
    payment_type,
    ROUND(paid_value, 0)                                                         AS paid_value,
    ROUND(100.0 * paid_value / SUM(paid_value) OVER (PARTITION BY quarter), 1)   AS share_pct
FROM by_quarter
ORDER BY quarter, paid_value DESC, payment_type;
