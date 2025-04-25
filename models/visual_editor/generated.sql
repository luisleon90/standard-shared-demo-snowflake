WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), join_1 AS (
  SELECT
    fct_orders.ORDER_KEY,
    fct_orders.CUSTOMER_KEY,
    dim_customers.REGION
  FROM fct_orders
  LEFT JOIN dim_customers
    ON fct_orders.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    REGION,
    COUNT(ORDER_KEY) AS ORDER_COUNT
  FROM join_1
  GROUP BY
    REGION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    ORDER_COUNT DESC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated