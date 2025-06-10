WITH dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), aggregate_1 AS (
  SELECT
    NATION,
    COUNT(*) AS CUSTOMER_COUNT
  FROM dim_customers
  GROUP BY
    NATION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    NATION ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql