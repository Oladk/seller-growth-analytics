-- Q3. Customer retention by cohort (month of first purchase), on customer_unique_id.
WITH customer_months AS (
    SELECT DISTINCT customer_unique_id, purchase_month AS activity_month
    FROM marts.fct_orders, staging.params AS p
    WHERE is_valid_order AND purchase_month >= p.period_start AND purchase_month < p.period_end
),
cohorts AS (
    SELECT customer_unique_id, MIN(activity_month) AS cohort_month
    FROM customer_months
    GROUP BY customer_unique_id
)
SELECT
    c.cohort_month,
    DATE_DIFF('month', c.cohort_month, m.activity_month)  AS months_since_first_purchase,
    COUNT(DISTINCT m.customer_unique_id)                  AS active_customers
FROM customer_months AS m
JOIN cohorts AS c USING (customer_unique_id)
GROUP BY ALL
ORDER BY 1, 2;
