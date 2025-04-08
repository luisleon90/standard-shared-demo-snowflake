WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    CUSTOMER_KEY,
    NATION,
    REGION,
    MARKET_SEGMENT
  FROM {{ ref('dim_customers') }}
), join_1 AS (
  SELECT
    fct_orders.ORDER_KEY,
    fct_orders.ORDER_DATE,
    fct_orders.ORDER_TIME,
    fct_orders.CUSTOMER_KEY,
    fct_orders.STATUS_CODE,
    fct_orders.PRIORITY_CODE,
    fct_orders.CLERK_NAME,
    fct_orders.SHIP_PRIORITY,
    fct_orders.ORDER_COUNT,
    fct_orders.RETURN_COUNT,
    fct_orders.GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT,
    dim_customers.NATION,
    dim_customers.REGION,
    dim_customers.MARKET_SEGMENT
  FROM fct_orders
  LEFT JOIN dim_customers
    ON fct_orders.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    ORDER_DATE ASC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated