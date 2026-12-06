-- Q4. How concentrated is GMV? Cumulative share by seller (SUM OVER).
WITH seller_gmv AS (
    SELECT seller_id, SUM(price) AS gmv
    FROM marts.fct_order_items, staging.params AS p
    WHERE is_valid_order AND purchase_month >= p.period_start AND purchase_month < p.period_end
    GROUP BY seller_id
),
ranked AS (
    SELECT
        seller_id,
        gmv,
        ROW_NUMBER() OVER (ORDER BY gmv DESC, seller_id)                          AS seller_rank,
        COUNT(*) OVER ()                                                          AS n_sellers,
        SUM(gmv) OVER (ORDER BY gmv DESC, seller_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
            / SUM(gmv) OVER ()                                                    AS cumulative_share
    FROM seller_gmv
)
SELECT
    seller_rank,
    ROUND(100.0 * seller_rank / n_sellers, 2)  AS pct_of_sellers,
    ROUND(gmv, 2)                              AS gmv,
    ROUND(100.0 * cumulative_share, 2)         AS cumulative_gmv_pct
FROM ranked
ORDER BY seller_rank;
