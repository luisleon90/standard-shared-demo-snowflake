WITH dim_parts AS (
  /* Parts dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_parts') }}
), aggregate_1 AS (
  SELECT
    PART_KEY,
    SUM(RETAIL_PRICE) AS sum_RETAIL_PRICE
  FROM dim_parts
  GROUP BY
    PART_KEY
), untitled_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM untitled_sql