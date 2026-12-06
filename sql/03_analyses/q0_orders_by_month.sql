-- Q0. Order volume by month, to see where the data is complete.
SELECT purchase_month, COUNT(*) AS orders
FROM marts.fct_orders
GROUP BY purchase_month
ORDER BY purchase_month;
