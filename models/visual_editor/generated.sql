WITH all_days AS (
  SELECT
    *
  FROM {{ ref('all_days') }}
), formula_1 AS (
  SELECT
    ROW_NUMBER() OVER (ORDER BY NULL) AS RANDOM_NUMBER
  FROM all_days
  LIMIT 100
), generated AS (
  SELECT
    *
  FROM formula_1
)
SELECT
  *
FROM generated