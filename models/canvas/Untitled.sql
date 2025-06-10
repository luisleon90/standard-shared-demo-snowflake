WITH dim_parts AS (
  SELECT
    *
  FROM {{ ref('dim_parts') }}
), filter_1 AS (
  SELECT
    *
  FROM dim_parts
  WHERE
    CONTAINER = 'JUMBO PKG' AND MANUFACTURER <> 'Manufacturer#5'
), formula_1 AS (
  SELECT
    *,
    1 AS COUNT_JUMBO
  FROM filter_1
), aggregate_1 AS (
  SELECT
    MANUFACTURER,
    COUNT(COUNT_JUMBO) AS COUNT_JUMBO
  FROM formula_1
  GROUP BY
    MANUFACTURER
), untitled_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM untitled_sql