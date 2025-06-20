WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), filter_1 AS (
  SELECT
    NATION,
    ACCOUNT_BALANCE
  FROM dim_customers
  WHERE
    ACCOUNT_BALANCE < 0
), aggregate_1 AS (
  SELECT
    NATION,
    COUNT(*) AS NEGATIVE_BALANCE_COUNT,
    SUM(ACCOUNT_BALANCE) AS TOTAL_NEGATIVE_BALANCE
  FROM filter_1
  GROUP BY
    NATION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_NEGATIVE_BALANCE DESC
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1