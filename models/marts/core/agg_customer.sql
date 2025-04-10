WITH dim_customers AS (
  SELECT
    NATION,
    CUSTOMER_KEY,
    ACCOUNT_BALANCE,
    LIFETIME_VALUE
  FROM {{ ref('dim_customers') }}
), aggregate_1 AS (
  SELECT
    NATION,
    COUNT(CUSTOMER_KEY) AS CUSTOMER_COUNT,
    SUM(ACCOUNT_BALANCE) AS TOTAL_ACCOUNT_BALANCE,
    AVG(LIFETIME_VALUE) AS AVG_LIFETIME_VALUE
  FROM dim_customers
  GROUP BY
    NATION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    NATION ASC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated