-- customer_id changes with every order. customer_unique_id is the real person.
-- Using customer_id to measure repeat purchase would show almost no repeat buyers.
CREATE OR REPLACE VIEW staging.stg_customers AS
SELECT customer_id, customer_unique_id, customer_city, customer_state
FROM raw.customers;
