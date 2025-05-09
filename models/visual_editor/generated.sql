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
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
  FROM {{ ref('dim_customers') }}
), fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT,
    ORDER_KEY
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_SALES,
    COUNT(ORDER_KEY) AS TOTAL_ORDERS
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), join_1 AS (
  SELECT
    dim_customers.CUSTOMER_KEY,
    dim_customers.NAME,
    dim_customers.ADDRESS,
    dim_customers.NATION,
    dim_customers.REGION,
    dim_customers.PHONE_NUMBER,
    dim_customers.ACCOUNT_BALANCE,
    dim_customers.MARKET_SEGMENT,
    dim_customers.LIFETIME_VALUE,
    dim_customers.IS_HIGH_VALUE,
    dim_customers.IS_MID_VALUE,
    dim_customers.IS_LOW_VALUE,
    aggregate_1.TOTAL_SALES,
    aggregate_1.TOTAL_ORDERS
  FROM dim_customers
  LEFT JOIN aggregate_1
    ON dim_customers.CUSTOMER_KEY = aggregate_1.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    *,
    CASE WHEN TOTAL_ORDERS > 10 THEN TOTAL_SALES * 0.8 ELSE TOTAL_SALES END AS DISCOUNTED_SALES
  FROM join_1
), order_1 AS (
  SELECT
    *
  FROM formula_1
  ORDER BY
    CUSTOMER_KEY ASC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated