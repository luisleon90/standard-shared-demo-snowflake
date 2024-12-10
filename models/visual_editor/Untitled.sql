WITH fct_orders AS (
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
), dim_customers AS (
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
  FROM {{ ref('dim_customers', v=2) }}
), join_1 AS (
  SELECT
    dim_customers.CUSTOMER_KEY,
    dim_customers.REGION,
    fct_orders.ORDER_KEY,
    fct_orders.ORDER_DATE,
    fct_orders.NET_ITEM_SALES_AMOUNT
  FROM dim_customers
  JOIN fct_orders
    ON dim_customers.CUSTOMER_KEY = fct_orders.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    *,
    DATE_PART(MONTH, ORDER_DATE) AS order_month
  FROM join_1
), aggregation_1 AS (
  SELECT
    order_month,
    COUNT(DISTINCT CUSTOMER_KEY) AS countd_CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT,
    COUNT(ORDER_KEY) AS count_ORDER_KEY
  FROM formula_1
  GROUP BY
    order_month
)
SELECT
  *
FROM aggregation_1