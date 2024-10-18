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
), dim_customers_v2 AS (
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
), join_1 AS (
  SELECT
    dim_customers_v2.CUSTOMER_KEY,
    dim_customers_v2.NAME,
    fct_orders.ORDER_KEY,
    fct_orders.ITEM_TAX_AMOUNT
  FROM dim_customers_v2
  JOIN fct_orders
    ON dim_customers_v2.CUSTOMER_KEY = fct_orders.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    ORDER_KEY AS ORDER_KEY,
    NAME AS NAME,
    SUM(ITEM_TAX_AMOUNT) AS sum_ITEM_TAX_AMOUNT
  FROM join_1
  GROUP BY
    1,
    2
), formula_1 AS (
  SELECT
    sum_ITEM_TAX_AMOUNT,
    ORDER_KEY,
    NAME,
    SPLIT_PART(name, '#', 2) AS name_part_1
  FROM aggregate_1
)
SELECT
  *
FROM formula_1