WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    ORDER_KEY,
    GROSS_ITEM_SALES_AMOUNT,
    NET_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    CUSTOMER_KEY,
    NAME,
    ADDRESS,
    REGION,
    NATION,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    LIFETIME_VALUE,
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
  FROM {{ ref('dim_customers') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    COUNT(DISTINCT ORDER_KEY) AS TOTAL_ORDERS,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_GROSS_SALES,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_NET_SALES,
    SUM(ITEM_DISCOUNT_AMOUNT) AS TOTAL_DISCOUNTS,
    SUM(ITEM_TAX_AMOUNT) AS TOTAL_TAXES
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_ORDERS DESC
), join_1 AS (
  SELECT
    order_1.CUSTOMER_KEY,
    order_1.TOTAL_ORDERS,
    order_1.TOTAL_GROSS_SALES,
    order_1.TOTAL_NET_SALES,
    order_1.TOTAL_DISCOUNTS,
    order_1.TOTAL_TAXES,
    dim_customers.NAME,
    dim_customers.ADDRESS,
    dim_customers.REGION,
    dim_customers.NATION,
    dim_customers.PHONE_NUMBER,
    dim_customers.ACCOUNT_BALANCE,
    dim_customers.MARKET_SEGMENT,
    dim_customers.LIFETIME_VALUE,
    dim_customers.IS_HIGH_VALUE,
    dim_customers.IS_MID_VALUE,
    dim_customers.IS_LOW_VALUE
  FROM order_1
  LEFT JOIN dim_customers
    USING (CUSTOMER_KEY)
), untitled_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM untitled_sql