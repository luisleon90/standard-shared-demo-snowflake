WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    ORDER_KEY
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    CUSTOMER_KEY,
    NAME
  FROM {{ ref('dim_customers') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    COUNT(ORDER_KEY) AS ORDER_COUNT
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), join_1 AS (
  SELECT
    dim_customers.NAME,
    aggregate_1.ORDER_COUNT
  FROM aggregate_1
  JOIN dim_customers
    ON aggregate_1.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    ORDER_COUNT DESC
  LIMIT 10
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1