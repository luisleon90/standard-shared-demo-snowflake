WITH dim_customers_v2 AS (
  SELECT
    CUSTOMER_KEY,
    REGION,
    NAME,
    ADDRESS,
    NATION,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    LIFETIME_VALUE,
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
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
    dim_customers_v2.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    dim_customers_v2.REGION,
    dim_customers_v2.NAME,
    dim_customers_v2.ADDRESS,
    dim_customers_v2.NATION,
    dim_customers_v2.PHONE_NUMBER,
    dim_customers_v2.ACCOUNT_BALANCE,
    dim_customers_v2.MARKET_SEGMENT,
    dim_customers_v2.LIFETIME_VALUE,
    dim_customers_v2.IS_HIGH_VALUE,
    dim_customers_v2.IS_MID_VALUE,
    dim_customers_v2.IS_LOW_VALUE
  FROM fct_orders
  LEFT JOIN dim_customers_v2
    ON fct_orders.CUSTOMER_KEY = dim_customers_v2.CUSTOMER_KEY
)
SELECT
  *
FROM join_1