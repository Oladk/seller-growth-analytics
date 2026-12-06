-- Q6. Seller segmentation (RFM with NTILE quintiles), with one action per segment.
-- R = days since last sale (fewer is better), F = number of orders, M = GMV.
WITH seller_stats AS (
    SELECT
        i.seller_id,
        DATE_DIFF('day', CAST(MAX(i.purchased_at) AS DATE), p.observation_date) AS recency_days,
        COUNT(DISTINCT i.order_id)                                              AS frequency,
        SUM(i.price)                                                            AS monetary
    FROM marts.fct_order_items AS i, staging.params AS p
    WHERE i.is_valid_order AND i.purchase_month < p.period_end
    GROUP BY i.seller_id, p.observation_date
),
scored AS (
    SELECT
        *,
        -- seller_id breaks ties, so the same seller always lands in the same group on every run
        NTILE(5) OVER (ORDER BY recency_days DESC, seller_id) AS r_score,   -- 5 = sold most recently
        NTILE(5) OVER (ORDER BY frequency, seller_id)         AS f_score,   -- 5 = most orders
        NTILE(5) OVER (ORDER BY monetary, seller_id)          AS m_score    -- 5 = highest GMV
    FROM seller_stats
)
SELECT
    *,
    CASE
        WHEN r_score >= 4 AND f_score >= 4 THEN '1. Top sellers'
        WHEN r_score >= 4 AND f_score <= 2 THEN '2. New or small, active'
        WHEN r_score >= 3 AND f_score >= 3 THEN '3. Steady'
        WHEN r_score <= 2 AND f_score >= 3 THEN '4. At risk'
        WHEN r_score <= 2 AND f_score <= 2 THEN '5. Dormant'
        ELSE                                    '6. Occasional'
    END AS segment
FROM scored;
