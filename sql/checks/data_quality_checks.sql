-- Contrôles de qualité des données, exécutés après chaque chargement.
-- severity = 'bloquant' -> doit valoir 0, sinon le pipeline s'arrête
-- severity = 'alerte'   -> problème connu, traité par une règle, noté dans docs/journal_des_problemes_de_donnees.md
-- severity = 'info'     -> bon à savoir, aucune action
SELECT 'fct_orders : order_id en double' AS check_name, 'bloquant' AS severity,
       COUNT(*) - COUNT(DISTINCT order_id) AS failing_rows
FROM marts.fct_orders
UNION ALL
SELECT 'fct_order_items : (order_id, order_item_id) en double', 'bloquant',
       COUNT(*) - COUNT(DISTINCT (order_id, order_item_id))
FROM marts.fct_order_items
UNION ALL
SELECT 'fct_order_items : prix ou frais de port négatif', 'bloquant',
       COUNT(*) FILTER (WHERE price < 0 OR freight_value < 0)
FROM marts.fct_order_items
UNION ALL
SELECT 'fct_order_items : articles perdus dans la jointure avec les commandes', 'bloquant',
       (SELECT COUNT(*) FROM raw.order_items) - COUNT(*)
FROM marts.fct_order_items
UNION ALL
SELECT 'fct_seller_funnel : mql_id en double', 'bloquant',
       COUNT(*) - COUNT(DISTINCT mql_id)
FROM marts.fct_seller_funnel
UNION ALL
SELECT 'contrats signés sans lead correspondant', 'bloquant',
       COUNT(*) FILTER (WHERE mql_id NOT IN (SELECT mql_id FROM staging.stg_mql))
FROM staging.stg_closed_deals
UNION ALL
SELECT 'commandes dont le montant payé diffère de articles + port de plus de 1 BRL', 'alerte',
       COUNT(*) FILTER (WHERE ABS(paid_value - (items_value + freight_value)) > 1 AND n_items > 0)
FROM marts.fct_orders
UNION ALL
SELECT 'commandes sans article (surtout indisponibles ou annulées)', 'alerte',
       COUNT(*) FILTER (WHERE n_items = 0)
FROM marts.fct_orders
UNION ALL
SELECT 'commandes sans aucun paiement', 'alerte',
       COUNT(*) FILTER (WHERE paid_value IS NULL)
FROM marts.fct_orders
UNION ALL
SELECT 'commandes livrées sans date de livraison', 'alerte',
       COUNT(*) FILTER (WHERE order_status = 'delivered' AND delivered_at IS NULL)
FROM marts.fct_orders
UNION ALL
SELECT 'commandes remises au transporteur avant l''approbation du paiement', 'alerte',
       COUNT(*) FILTER (WHERE shipped_at < approved_at)
FROM marts.fct_orders
UNION ALL
SELECT 'avis bruts au-delà d''un par commande (gardé : le plus récent)', 'alerte',
       (SELECT COUNT(*) FROM raw.order_reviews) - (SELECT COUNT(*) FROM staging.stg_reviews)
UNION ALL
SELECT 'paiements de type not_defined (exclus)', 'alerte',
       COUNT(*) FILTER (WHERE payment_type = 'not_defined')
FROM raw.order_payments
UNION ALL
SELECT 'leads sans origine (classés unknown)', 'info',
       COUNT(*) FILTER (WHERE origin IS NULL)
FROM raw.marketing_qualified_leads
UNION ALL
SELECT 'commandes hors fenêtre d''analyse (gardées, exclues des tendances)', 'info',
       COUNT(*) FILTER (WHERE purchased_at < (SELECT period_start FROM staging.params)
                           OR purchased_at >= (SELECT period_end FROM staging.params))
FROM marts.fct_orders;
