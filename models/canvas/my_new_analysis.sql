WITH dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), fct_orders AS (
  /* orders fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), join_1 AS (
  SELECT
    *
  FROM dim_customers
  JOIN fct_orders
    ON dim_customers.CUSTOMER_KEY = fct_orders.CUSTOMER_KEY
), my_new_analysis_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM my_new_analysis_sql