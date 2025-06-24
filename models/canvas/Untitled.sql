WITH dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), filter_1 AS (
  SELECT
    *
  FROM dim_customers
  WHERE
    REGION = 'Central'
), untitled_sql AS (
  SELECT
    *
  FROM filter_1
)
SELECT
  *
FROM untitled_sql