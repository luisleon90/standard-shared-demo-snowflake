WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers', v=2) }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_SPENT,
    COUNT(DISTINCT ORDER_KEY) AS TOTAL_ORDERS
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), rename_2 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS DIM_CUSTOMERS_CUSTOMER_KEY)
  FROM dim_customers
), rename_1 AS (
  SELECT
    CUSTOMER_KEY AS CUSTOMER_ORDERS_CUSTOMER_KEY,
    TOTAL_SPENT,
    TOTAL_ORDERS
  FROM aggregate_1
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON CUSTOMER_ORDERS.CUSTOMER_ORDERS_CUSTOMER_KEY = DIM_CUSTOMERS.CUSTOMER_KEY
), rename_3 AS (
  SELECT
    CUSTOMER_ORDERS_CUSTOMER_KEY AS CUSTOMER_KEY,
    TOTAL_SPENT,
    TOTAL_ORDERS,
    LIFETIME_VALUE,
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
  FROM join_1
), order_1 AS (
  SELECT
    *
  FROM rename_3
  ORDER BY
    TOTAL_SPENT DESC
), customerltv_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM customerltv_sql