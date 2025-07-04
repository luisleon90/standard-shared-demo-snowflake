WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT,
    ORDER_KEY
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS SUM_NET_ITEM_SALES_AMOUNT,
    COUNT(ORDER_KEY) AS COUNT_ORDER_KEY
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), join_1 AS (
  SELECT
    aggregate_1.CUSTOMER_KEY,
    aggregate_1.SUM_NET_ITEM_SALES_AMOUNT,
    aggregate_1.COUNT_ORDER_KEY,
    dim_customers.NAME,
    dim_customers.ADDRESS
  FROM aggregate_1
  LEFT JOIN dim_customers
    USING (CUSTOMER_KEY)
), order_summary_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM order_summary_sql