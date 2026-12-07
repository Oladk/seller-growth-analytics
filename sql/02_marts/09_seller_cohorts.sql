-- TABLE : rétention des vendeurs par cohorte (mois de la première vente), pour le rapport Power BI.
-- Le notebook 04 refait ce calcul en pandas à partir de l'activité mensuelle de chaque vendeur.
-- Un vendeur est « actif » un mois donné s'il a fait au moins une vente valide ce mois-là.
CREATE OR REPLACE TABLE marts.seller_cohorts AS
WITH seller_months AS (
    SELECT DISTINCT seller_id, purchase_month AS activity_month
    FROM marts.fct_order_items, staging.params AS p
    WHERE is_valid_order AND purchase_month >= p.period_start AND purchase_month < p.period_end
),
cohorts AS (
    SELECT seller_id, MIN(activity_month) AS cohort_month
    FROM seller_months
    GROUP BY seller_id
),
activity AS (
    SELECT
        c.cohort_month,
        DATE_DIFF('month', c.cohort_month, m.activity_month) AS months_since_first_sale,
        COUNT(DISTINCT m.seller_id)                          AS active_sellers
    FROM seller_months AS m
    JOIN cohorts AS c USING (seller_id)
    GROUP BY ALL
)
SELECT
    cohort_month,
    months_since_first_sale,
    active_sellers,
    FIRST_VALUE(active_sellers) OVER (PARTITION BY cohort_month ORDER BY months_since_first_sale) AS cohort_size,
    ROUND(100.0 * active_sellers
          / FIRST_VALUE(active_sellers) OVER (PARTITION BY cohort_month ORDER BY months_since_first_sale), 1) AS retention_pct
FROM activity
ORDER BY cohort_month, months_since_first_sale;
