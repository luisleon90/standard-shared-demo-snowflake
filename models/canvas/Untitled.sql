WITH fct_order_items AS (
  SELECT
    *
  FROM ANALYTICS.PROD.FCT_ORDER_ITEMS
), dim_customers AS (
  SELECT
    CUSTOMER_KEY,
    NAME,
    REGION,
    NATION
  FROM {{ ref('dim_customers') }}
), filter_1 AS (
  SELECT
    CUSTOMER_KEY,
    GROSS_ITEM_SALES_AMOUNT
  FROM fct_order_items
  WHERE
    FCT_ORDER_ITEMS.ORDER_DATE >= DATE_TRUNC('QUARTER', CURRENT_DATE) - INTERVAL '1 QUARTER'
    AND FCT_ORDER_ITEMS.ORDER_DATE < DATE_TRUNC('QUARTER', CURRENT_DATE)
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_ORDER_VALUE
  FROM filter_1
  GROUP BY
    CUSTOMER_KEY
), join_1 AS (
  SELECT
    aggregate_1.CUSTOMER_KEY,
    aggregate_1.TOTAL_ORDER_VALUE,
    dim_customers.NAME,
    dim_customers.REGION,
    dim_customers.NATION
  FROM aggregate_1
  LEFT JOIN dim_customers
    ON aggregate_1.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    TOTAL_ORDER_VALUE DESC
  LIMIT 10
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql