-- Un avis par commande. Certaines commandes ont plusieurs avis (le client l'a modifié,
-- ou un avis a été rattaché à plusieurs commandes). On garde la réponse la plus récente.
CREATE OR REPLACE VIEW staging.stg_reviews AS
SELECT order_id, review_id, review_score, review_creation_date, review_answer_timestamp
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY order_id
                           ORDER BY review_answer_timestamp DESC, review_id) AS rn
    FROM raw.order_reviews
)
WHERE rn = 1;
