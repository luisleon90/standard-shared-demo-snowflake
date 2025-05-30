WITH dim_customers AS (
  SELECT
    CUSTOMER_KEY,
    NAME,
    ADDRESS,
    NATION,
    REGION,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    LIFETIME_VALUE,
    TIER_NAME
  FROM {{ ref('dim_customers') }}
), fct_orders AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    ORDER_TIME,
    CUSTOMER_KEY,
    STATUS_CODE,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    ORDER_COUNT,
    RETURN_COUNT,
    GROSS_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), join_1 AS (
  SELECT
    dim_customers.NAME AS CUSTOMER_NAME,
    fct_orders.ORDER_KEY,
    fct_orders.ORDER_DATE,
    fct_orders.ORDER_TIME,
    fct_orders.CUSTOMER_KEY,
    dim_customers.REGION,
    fct_orders.STATUS_CODE,
    fct_orders.PRIORITY_CODE,
    fct_orders.CLERK_NAME,
    fct_orders.SHIP_PRIORITY,
    fct_orders.ORDER_COUNT,
    fct_orders.RETURN_COUNT,
    fct_orders.GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT
  FROM fct_orders
  JOIN dim_customers
    ON fct_orders.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    ORDER_DATE ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql