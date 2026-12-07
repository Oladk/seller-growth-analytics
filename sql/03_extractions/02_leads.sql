-- Notebook 02. Une ligne par lead (tous les leads), du premier contact au contrat.
-- Les informations sur le vendeur (type, secteur) n'existent que pour les leads signés.
SELECT
    mql_id,
    first_contact_date,
    contact_month,
    origin,
    landing_page_id,
    is_won,
    won_at,
    days_to_close,
    sr_id,
    lead_type,
    business_type,
    business_segment,
    in_order_sample,
    days_to_first_sale,
    window_30_observed
FROM marts.fct_seller_funnel
ORDER BY mql_id;
