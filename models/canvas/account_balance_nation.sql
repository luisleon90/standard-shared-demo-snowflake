WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), aggregate_1 AS (
  SELECT
    NATION,
    SUM(ACCOUNT_BALANCE) AS TOTAL_ACCOUNT_BALANCE
  FROM dim_customers
  GROUP BY
    NATION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_ACCOUNT_BALANCE DESC
), account_balance_nation AS (
  SELECT
    NATION,
    TOTAL_ACCOUNT_BALANCE
  FROM order_1
)
SELECT
  *
FROM account_balance_nation