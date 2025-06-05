WITH dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    REGION,
    AVG(ACCOUNT_BALANCE) AS avg_ACCOUNT_BALANCE
  FROM dim_customers
  GROUP BY
    CUSTOMER_KEY,
    REGION
), average_customer_balances_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM average_customer_balances_sql