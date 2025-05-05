WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    CUSTOMER_KEY,
    REGION
  FROM {{ ref('dim_customers') }}
), filter_1 AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    CUSTOMER_KEY
  FROM fct_orders
  WHERE
    ORDER_DATE >= CURRENT_DATE - INTERVAL '30 DAYS'
), join_1 AS (
  SELECT
    dim_customers.REGION,
    filter_1.ORDER_KEY
  FROM filter_1
  JOIN dim_customers
    ON filter_1.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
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
), my_new_aggregation AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM my_new_aggregation