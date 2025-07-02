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
), aggregation AS (
  SELECT
    NATION,
    AVG(LIFETIME_VALUE) AS avg_LIFETIME_VALUE
  FROM filter
  GROUP BY
    NATION
), customers_europe_sql AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM customers_europe_sql