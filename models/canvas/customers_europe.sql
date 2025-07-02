WITH dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), filter AS (
  SELECT
    *
  FROM dim_customers
  WHERE
    REGION = 'EUROPE'
), customers_europe_sql AS (
  SELECT
    *
  FROM filter
)
SELECT
  *
FROM customers_europe_sql