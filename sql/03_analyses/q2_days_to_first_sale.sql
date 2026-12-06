-- Q2. Distribution of the delay between contract and first sale (sellers who sold).
SELECT days_to_first_sale
FROM marts.fct_seller_funnel
WHERE is_won AND days_to_first_sale IS NOT NULL;
