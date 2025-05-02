WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), join_1 AS (
  SELECT
    dim_customers.NAME AS CUSTOMER_NAME,
    dim_customers.ADDRESS AS CUSTOMER_ADDRESS,
    dim_customers.NATION AS CUSTOMER_NATION,
    dim_customers.REGION AS CUSTOMER_REGION,
    dim_customers.PHONE_NUMBER AS CUSTOMER_PHONE_NUMBER,
    dim_customers.ACCOUNT_BALANCE AS CUSTOMER_ACCOUNT_BALANCE,
    dim_customers.MARKET_SEGMENT AS CUSTOMER_MARKET_SEGMENT,
    dim_customers.LIFETIME_VALUE AS CUSTOMER_LIFETIME_VALUE,
    dim_customers.TIER_NAME AS CUSTOMER_TIER_NAME,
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
    fct_orders.NET_ITEM_SALES_AMOUNT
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