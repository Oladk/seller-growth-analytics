-- Analysis window, defined once and reused everywhere.
-- Orders start in Sept 2016 but the first months are very thin, and orders stop
-- in practice at the end of August 2018 (a few dozen stray rows after that).
-- Trends therefore use full months from 2017-01 to 2018-08.
CREATE SCHEMA IF NOT EXISTS staging;

CREATE OR REPLACE TABLE staging.params AS
SELECT
    DATE '2017-01-01' AS period_start,       -- first full month used for trends
    DATE '2018-09-01' AS period_end,         -- exclusive: last full month is 2018-08
    DATE '2018-08-31' AS observation_date;   -- "today" for recency and activation windows
