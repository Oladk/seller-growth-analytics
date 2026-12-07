-- DIMENSION : calendrier, une ligne par jour, utilisé par le tableau de bord.
CREATE OR REPLACE TABLE marts.dim_date AS
SELECT
    CAST(d AS DATE)                                   AS date,
    CAST(DATE_TRUNC('month', d) AS DATE)              AS month,
    YEAR(d)                                           AS year,
    MONTH(d)                                          AS month_number,
    STRFTIME(d, '%Y-%m')                              AS year_month,
    DAYOFWEEK(d)                                      AS day_of_week
FROM GENERATE_SERIES(TIMESTAMP '2016-09-01', TIMESTAMP '2018-12-31', INTERVAL 1 DAY) AS t(d);
