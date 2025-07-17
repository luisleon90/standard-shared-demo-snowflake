WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers', v=2) }}
), rename_1 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS FCT_ORDERS_CUSTOMER_KEY)
  FROM fct_orders
), rename_2 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS DIM_CUSTOMERS_CUSTOMER_KEY)
  FROM dim_customers
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON rename_1.FCT_ORDERS_CUSTOMER_KEY = rename_2.DIM_CUSTOMERS_CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    PRIORITY_CODE,
    NATION,
    SUM(ORDER_COUNT) AS TOTAL_ORDERS
  FROM join_1
  GROUP BY
    PRIORITY_CODE,
    NATION
), rename_3 AS (
  SELECT
    PRIORITY_CODE,
    NATION,
    TOTAL_ORDERS
  FROM aggregate_1
), order_1 AS (
  SELECT
    *
  FROM rename_3
  ORDER BY
    TOTAL_ORDERS DESC
), orders_by_priority_code_sql AS (
  SELECT
    PRIORITY_CODE,
    NATION,
    TOTAL_ORDERS
  FROM order_1
)
SELECT
  *
FROM orders_by_priority_code_sql