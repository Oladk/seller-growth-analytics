-- FACT: one row per marketing qualified lead, followed to contract and first sale.
-- Activation windows are only counted when the window is fully observed:
-- a seller signed on 2018-08-20 cannot be judged on "sold within 30 days",
-- because the order data stops at the end of August 2018.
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
    s.first_sale_at,
    DATE_DIFF('day', CAST(d.won_at AS DATE), CAST(s.first_sale_at AS DATE)) AS days_to_first_sale,
    -- is the window fully covered by the data?
    CAST(d.won_at AS DATE) + 30 <= p.observation_date                  AS window_30_observed,
    CAST(d.won_at AS DATE) + 60 <= p.observation_date                  AS window_60_observed,
    CAST(d.won_at AS DATE) + 90 <= p.observation_date                  AS window_90_observed
FROM staging.stg_mql AS m
LEFT JOIN staging.stg_closed_deals AS d USING (mql_id)
LEFT JOIN marts.dim_seller AS s ON s.seller_id = d.seller_id
CROSS JOIN staging.params AS p;
