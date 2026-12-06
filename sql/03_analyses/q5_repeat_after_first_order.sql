-- Q5. Do customers whose FIRST order arrived late come back less?
-- Only first orders placed before 2018-03-01, so every customer has at least 6 months to come back.
-- Repeat = a second valid order within 180 days.
WITH first_orders AS (
    SELECT customer_unique_id, purchased_at, is_late, review_score
    FROM marts.fct_orders
    WHERE customer_order_number = 1 AND is_delivered AND purchased_at < DATE '2018-03-01'
),
second_orders AS (
    SELECT customer_unique_id, MIN(purchased_at) AS second_purchase_at
    FROM marts.fct_orders
    WHERE customer_order_number >= 2 AND is_valid_order
    GROUP BY customer_unique_id
)
SELECT
    CASE WHEN f.is_late THEN 'first order late' ELSE 'first order on time' END AS first_experience,
    COUNT(*)                                                                    AS customers,
    ROUND(AVG(f.review_score), 2)                                               AS avg_review_first_order,
    ROUND(100.0 * AVG(CASE WHEN DATE_DIFF('day', f.purchased_at, s.second_purchase_at) <= 180
                           THEN 1 ELSE 0 END), 2)                               AS repeat_within_180d_pct
FROM first_orders AS f
LEFT JOIN second_orders AS s USING (customer_unique_id)
GROUP BY 1
ORDER BY 1;
