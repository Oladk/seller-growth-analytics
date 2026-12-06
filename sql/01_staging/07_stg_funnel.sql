-- Marketing qualified leads (MQL): sellers who showed interest through a landing page.
CREATE OR REPLACE VIEW staging.stg_mql AS
SELECT
    mql_id,
    first_contact_date,
    landing_page_id,
    COALESCE(origin, 'unknown') AS origin      -- 60 leads have no origin at all
FROM raw.marketing_qualified_leads;

-- Closed deals: leads who signed a contract. sdr = sales development rep (qualifies),
-- sr = sales rep (closes). Ids are anonymized in the source.
CREATE OR REPLACE VIEW staging.stg_closed_deals AS
SELECT
    mql_id,
    seller_id,
    sdr_id,
    sr_id,
    won_date                                          AS won_at,
    COALESCE(business_segment, 'unknown')             AS business_segment,
    COALESCE(lead_type, 'unknown')                    AS lead_type,
    COALESCE(business_type, 'unknown')                AS business_type
FROM raw.closed_deals;
