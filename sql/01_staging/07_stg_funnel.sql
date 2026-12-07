-- Leads qualifiés par le marketing (MQL) : vendeurs intéressés via une page d'atterrissage.
CREATE OR REPLACE VIEW staging.stg_mql AS
SELECT
    mql_id,
    first_contact_date,
    landing_page_id,
    COALESCE(origin, 'unknown') AS origin      -- 60 leads n'ont aucune origine
FROM raw.marketing_qualified_leads;

-- Contrats signés : leads qui ont signé. sdr = commercial qui qualifie le lead,
-- sr = commercial qui signe le contrat. Les identifiants sont anonymisés à la source.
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
