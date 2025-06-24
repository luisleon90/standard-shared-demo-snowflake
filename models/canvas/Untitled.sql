WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    ORDER_DATE
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    MAX(ORDER_DATE) AS LATEST_ORDER_DATE
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), join_1 AS (
  SELECT
    aggregate_1.LATEST_ORDER_DATE
  FROM dim_customers
  LEFT JOIN aggregate_1
    ON dim_customers.CUSTOMER_KEY = aggregate_1.CUSTOMER_KEY
), untitled_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM untitled_sql