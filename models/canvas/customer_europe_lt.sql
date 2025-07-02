WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), filter_1 AS (
  SELECT
    NATION,
    LIFETIME_VALUE
  FROM dim_customers
  WHERE
    REGION = 'EUROPE'
), aggregate_1 AS (
  SELECT
    NATION,
    AVG(LIFETIME_VALUE) AS AVG_LIFETIME_VALUE
  FROM filter_1
  GROUP BY
    NATION
), customer_europe_lt_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM customer_europe_lt_sql