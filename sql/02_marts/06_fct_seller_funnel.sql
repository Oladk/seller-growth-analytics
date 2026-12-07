-- FAIT : une ligne par lead qualifié, suivi jusqu'au contrat puis à la première vente.
-- Une fenêtre d'activation n'est comptée que si elle est entièrement observée :
-- un vendeur signé le 2018-08-20 ne peut pas être jugé sur « a vendu dans les 30 jours »,
-- car les commandes s'arrêtent fin août 2018.
CREATE OR REPLACE TABLE marts.fct_seller_funnel AS
SELECT
    m.mql_id,
    m.first_contact_date,
    CAST(DATE_TRUNC('month', m.first_contact_date) AS DATE)            AS contact_month,
    m.origin,
    m.landing_page_id,
    d.mql_id IS NOT NULL                                               AS is_won,
    d.won_at,
    DATE_DIFF('day', m.first_contact_date, CAST(d.won_at AS DATE))     AS days_to_close,
    d.seller_id,
    d.sdr_id,
    d.sr_id,
    d.business_segment,
    d.lead_type,
    d.business_type,
    -- le vendeur apparaît-il dans l'échantillon de commandes ? Sinon, on ne peut pas suivre ses ventes.
    d.seller_id IN (SELECT seller_id FROM marts.fct_order_items)       AS in_order_sample,
    s.first_sale_at,
    DATE_DIFF('day', CAST(d.won_at AS DATE), CAST(s.first_sale_at AS DATE)) AS days_to_first_sale,
    -- la fenêtre est-elle entièrement couverte par les données ?
    CAST(d.won_at AS DATE) + 30 <= p.observation_date                  AS window_30_observed,
    CAST(d.won_at AS DATE) + 60 <= p.observation_date                  AS window_60_observed,
    CAST(d.won_at AS DATE) + 90 <= p.observation_date                  AS window_90_observed,
    -- nombre de jours pendant lesquels on peut suivre le vendeur après son contrat
    DATE_DIFF('day', CAST(d.won_at AS DATE), p.observation_date)       AS observed_days
FROM staging.stg_mql AS m
LEFT JOIN staging.stg_closed_deals AS d USING (mql_id)
LEFT JOIN marts.dim_seller AS s ON s.seller_id = d.seller_id
CROSS JOIN staging.params AS p;
