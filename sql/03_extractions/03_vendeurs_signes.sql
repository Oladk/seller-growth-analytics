-- Notebooks 03 et 08. Une ligne par vendeur signé, avec le délai de sa première vente
-- et le nombre de jours pendant lesquels on peut l'observer (jusqu'à la fin des commandes).
SELECT
    f.seller_id,
    f.won_at,
    f.days_to_close,            -- jours entre le premier contact et le contrat
    f.origin,
    f.lead_type,
    f.business_type,
    f.business_segment,
    s.seller_state,
    f.in_order_sample,          -- le vendeur apparaît-il dans l'échantillon de commandes ?
    f.first_sale_at,
    f.days_to_first_sale,
    f.window_30_observed,
    f.window_60_observed,
    f.window_90_observed,
    f.observed_days             -- jours de suivi possibles après le contrat
FROM marts.fct_seller_funnel AS f
LEFT JOIN staging.stg_sellers AS s USING (seller_id)
WHERE f.is_won
ORDER BY f.seller_id;
