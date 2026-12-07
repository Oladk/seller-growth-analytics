-- customer_id change à chaque commande. customer_unique_id désigne la vraie personne.
-- Mesurer le réachat sur customer_id ne montrerait presque aucun client fidèle.
CREATE OR REPLACE VIEW staging.stg_customers AS
SELECT customer_id, customer_unique_id, customer_city, customer_state
FROM raw.customers;
