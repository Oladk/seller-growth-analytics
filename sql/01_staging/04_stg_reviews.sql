-- One review per order. Some orders have several reviews (the customer edited it,
-- or one review was attached to several orders). We keep the latest answer per order.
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
