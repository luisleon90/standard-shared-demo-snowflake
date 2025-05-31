WITH fct_orders AS (
  /* orders fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), join_1 AS (
  SELECT
    *
  FROM fct_orders
  JOIN dim_customers
    ON fct_orders.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    REGION,
    COUNT(DISTINCT ORDER_KEY) AS countd_ORDER_KEY
  FROM join_1
  GROUP BY
    REGION
), untitled_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM untitled_sql