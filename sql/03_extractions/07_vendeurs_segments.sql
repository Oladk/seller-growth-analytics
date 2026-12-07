-- Notebook 07. Une ligne par vendeur : son segment RFM (calculé dans marts.seller_rfm)
-- et la qualité de son service (avis, retards, annulations), pour comprendre pourquoi certains s'arrêtent.
SELECT
    r.seller_id,
    r.segment,
    r.recency_days,
    r.frequency,
    r.monetary,
    r.r_score,
    r.f_score,
    r.m_score,
    s.seller_state,
    COUNT(DISTINCT o.order_id)                                                    AS all_orders,
    COUNT(DISTINCT o.order_id) FILTER (WHERE NOT o.is_valid_order)                AS canceled_orders,
    COUNT(DISTINCT o.order_id) FILTER (WHERE o.is_delivered)                      AS delivered_orders,
    COUNT(DISTINCT o.order_id) FILTER (WHERE o.is_delivered AND o.is_late)        AS late_orders,
    COUNT(DISTINCT o.order_id) FILTER (WHERE o.review_score IS NOT NULL)          AS reviewed_orders,
    COUNT(DISTINCT o.order_id) FILTER (WHERE o.review_score <= 2)                 AS bad_reviews,
    MODE(i.category ORDER BY i.category)                                          AS main_category,   -- en cas d'égalité, ordre alphabétique
    MIN(i.purchased_at)                                                           AS first_sale_at
FROM marts.seller_rfm AS r
JOIN marts.fct_order_items AS i USING (seller_id)
JOIN marts.fct_orders AS o USING (order_id)
JOIN staging.stg_sellers AS s USING (seller_id)
GROUP BY ALL
ORDER BY r.seller_id;
