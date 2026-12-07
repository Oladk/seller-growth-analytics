-- COUCHE BRUTE : entonnoir marketing (leads qualifiés et contrats signés).
CREATE SCHEMA IF NOT EXISTS raw;

CREATE OR REPLACE TABLE raw.marketing_qualified_leads AS
SELECT * FROM read_csv('data/raw/olist_marketing_qualified_leads_dataset.csv', header = true, columns = {
    'mql_id': 'VARCHAR', 'first_contact_date': 'DATE', 'landing_page_id': 'VARCHAR', 'origin': 'VARCHAR'});

CREATE OR REPLACE TABLE raw.closed_deals AS
SELECT * FROM read_csv('data/raw/olist_closed_deals_dataset.csv', header = true, columns = {
    'mql_id': 'VARCHAR', 'seller_id': 'VARCHAR', 'sdr_id': 'VARCHAR', 'sr_id': 'VARCHAR',
    'won_date': 'TIMESTAMP', 'business_segment': 'VARCHAR', 'lead_type': 'VARCHAR',
    'lead_behaviour_profile': 'VARCHAR', 'has_company': 'BOOLEAN', 'has_gtin': 'BOOLEAN',
    'average_stock': 'VARCHAR', 'business_type': 'VARCHAR',
    'declared_product_catalog_size': 'DOUBLE', 'declared_monthly_revenue': 'DOUBLE'});
