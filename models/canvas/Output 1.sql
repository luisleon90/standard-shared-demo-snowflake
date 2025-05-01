WITH dim_customers AS (
  SELECT
    NATION,
    ACCOUNT_BALANCE
  FROM {{ ref('dim_customers') }}
), aggregate_1 AS (
  SELECT
    NATION,
    SUM(ACCOUNT_BALANCE) AS TOTAL_BALANCE
  FROM dim_customers
  GROUP BY
    NATION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    NATION ASC
  LIMIT 10
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1