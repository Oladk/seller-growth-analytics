-- Fenêtre d'analyse, définie une seule fois et réutilisée partout.
-- Les commandes commencent en septembre 2016, mais les premiers mois sont presque vides, et elles s'arrêtent
-- en pratique fin août 2018 (quelques dizaines de lignes isolées ensuite).
-- Les tendances utilisent donc les mois complets de 2017-01 à 2018-08.
CREATE SCHEMA IF NOT EXISTS staging;

CREATE OR REPLACE TABLE staging.params AS
SELECT
    DATE '2017-01-01' AS period_start,       -- premier mois complet utilisé pour les tendances
    DATE '2018-09-01' AS period_end,         -- exclu : le dernier mois complet est 2018-08
    DATE '2018-08-31' AS observation_date;   -- « aujourd'hui » pour la récence et les fenêtres d'activation
