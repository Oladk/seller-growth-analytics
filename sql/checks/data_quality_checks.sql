-- Data quality checks, run after every load.
-- severity = 'blocking'  -> must be 0, otherwise the pipeline stops
-- severity = 'warning'   -> known issue, handled by a rule, logged in docs/data_issues_log.md
-- severity = 'info'      -> worth knowing, no action needed
SELECT 'fct_orders: duplicate order_id' AS check_name, 'blocking' AS severity,
       COUNT(*) - COUNT(DISTINCT order_id) AS failing_rows
FROM marts.fct_orders
UNION ALL
SELECT 'fct_order_items: duplicate (order_id, order_item_id)', 'blocking',
       COUNT(*) - COUNT(DISTINCT (order_id, order_item_id))
FROM marts.fct_order_items
UNION ALL
SELECT 'fct_order_items: negative price or freight', 'blocking',
       COUNT(*) FILTER (WHERE price < 0 OR freight_value < 0)
FROM marts.fct_order_items
UNION ALL
SELECT 'fct_order_items: item rows lost in the join to orders', 'blocking',
       (SELECT COUNT(*) FROM raw.order_items) - COUNT(*)
FROM marts.fct_order_items
UNION ALL
SELECT 'fct_seller_funnel: duplicate mql_id', 'blocking',
       COUNT(*) - COUNT(DISTINCT mql_id)
FROM marts.fct_seller_funnel
UNION ALL
SELECT 'closed deals without a matching lead', 'blocking',
       COUNT(*) FILTER (WHERE mql_id NOT IN (SELECT mql_id FROM staging.stg_mql))
FROM staging.stg_closed_deals
UNION ALL
SELECT 'orders where paid value differs from items + freight by more than 1 BRL', 'warning',
       COUNT(*) FILTER (WHERE ABS(paid_value - (items_value + freight_value)) > 1 AND n_items > 0)
FROM marts.fct_orders
UNION ALL
SELECT 'orders with no item (mostly unavailable or canceled)', 'warning',
       COUNT(*) FILTER (WHERE n_items = 0)
FROM marts.fct_orders
UNION ALL
SELECT 'orders with no payment record', 'warning',
       COUNT(*) FILTER (WHERE paid_value IS NULL)
FROM marts.fct_orders
UNION ALL
SELECT 'delivered orders with no delivery date', 'warning',
       COUNT(*) FILTER (WHERE order_status = 'delivered' AND delivered_at IS NULL)
FROM marts.fct_orders
UNION ALL
SELECT 'orders handed to the carrier before payment approval', 'warning',
       COUNT(*) FILTER (WHERE shipped_at < approved_at)
FROM marts.fct_orders
UNION ALL
SELECT 'raw reviews beyond one per order (kept: latest)', 'warning',
       (SELECT COUNT(*) FROM raw.order_reviews) - (SELECT COUNT(*) FROM staging.stg_reviews)
UNION ALL
SELECT 'payments with type not_defined (excluded)', 'warning',
       COUNT(*) FILTER (WHERE payment_type = 'not_defined')
FROM raw.order_payments
UNION ALL
SELECT 'leads with no origin (set to unknown)', 'info',
       COUNT(*) FILTER (WHERE origin IS NULL)
FROM raw.marketing_qualified_leads
UNION ALL
SELECT 'orders outside the analysis window (kept, excluded from trends)', 'info',
       COUNT(*) FILTER (WHERE purchased_at < (SELECT period_start FROM staging.params)
                           OR purchased_at >= (SELECT period_end FROM staging.params))
FROM marts.fct_orders;
