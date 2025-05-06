WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), customer_details AS (
  SELECT
    CUSTOMER_KEY,
    REGION
  FROM {{ ref('customer_details') }}
), filter_1 AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    CUSTOMER_KEY,
    ORDER_COUNT
  FROM fct_orders
  WHERE
    ORDER_DATE >= CURRENT_DATE - INTERVAL '30 DAYS'
), join_1 AS (
  SELECT
    customer_details.REGION,
    filter_1.ORDER_COUNT
  FROM filter_1
  JOIN customer_details
    ON filter_1.CUSTOMER_KEY = customer_details.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    REGION,
    SUM(ORDER_COUNT) AS TOTAL_ORDERS
  FROM join_1
  GROUP BY
    REGION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_ORDERS DESC
), my_aggregate AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM my_aggregate