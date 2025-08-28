WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(ORDER_COUNT) AS TOTAL_ORDERS
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_ORDERS DESC
  LIMIT 10
), output_1 AS (
  SELECT
    CUSTOMER_KEY,
    TOTAL_ORDERS
  FROM order_1
)
SELECT
  *
FROM output_1