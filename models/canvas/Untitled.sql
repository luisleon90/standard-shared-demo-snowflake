WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), fct_orders AS (
  SELECT
    CUSTOMER_ID,
    ORDER_AMOUNT,
    ORDER_ID
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_ID,
    SUM(ORDER_AMOUNT) AS TOTAL_REVENUE,
    AVG(ORDER_AMOUNT) AS AVERAGE_ORDER_VALUE,
    COUNT(ORDER_ID) AS NUMBER_OF_ORDERS
  FROM fct_orders
  GROUP BY
    CUSTOMER_ID
), join_1 AS (
  SELECT
    dim_customers.CUSTOMER_ID,
    dim_customers.CUSTOMER_NAME,
    aggregate_1.TOTAL_REVENUE,
    aggregate_1.AVERAGE_ORDER_VALUE,
    aggregate_1.NUMBER_OF_ORDERS
  FROM dim_customers
  LEFT JOIN aggregate_1
    ON dim_customers.CUSTOMER_ID = aggregate_1.CUSTOMER_ID
), untitled_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM untitled_sql