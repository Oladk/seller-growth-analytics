-- TABLE : segment RFM de chaque vendeur (quintiles avec NTILE). Utilisée par le notebook 07 et par Power BI.
-- R = jours depuis la dernière vente (moins = mieux), F = nombre de commandes, M = GMV.
CREATE OR REPLACE TABLE marts.seller_rfm AS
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
        -- seller_id départage les égalités : un vendeur tombe toujours dans le même groupe
        NTILE(5) OVER (ORDER BY recency_days DESC, seller_id) AS r_score,   -- 5 = vente la plus récente
        NTILE(5) OVER (ORDER BY frequency, seller_id)         AS f_score,   -- 5 = le plus de commandes
        NTILE(5) OVER (ORDER BY monetary, seller_id)          AS m_score    -- 5 = le plus gros GMV
    FROM seller_stats
)
SELECT
    *,
    CASE
        WHEN r_score >= 4 AND f_score >= 4 THEN '1. Meilleurs vendeurs'
        WHEN r_score >= 4 AND f_score <= 2 THEN '2. Nouveaux ou petits, actifs'
        WHEN r_score >= 3 AND f_score >= 3 THEN '3. Réguliers'
        WHEN r_score <= 2 AND f_score >= 3 THEN '4. À risque'
        WHEN r_score <= 2 AND f_score <= 2 THEN '5. Endormis'
        ELSE                                    '6. Occasionnels'
    END AS segment
FROM scored;
