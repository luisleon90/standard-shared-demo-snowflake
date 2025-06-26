WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    ORDER_COUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), join_1 AS (
  SELECT
    fct_orders.CUSTOMER_KEY,
    fct_orders.ORDER_COUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT,
    dim_customers.REGION,
    dim_customers.NAME,
    dim_customers.ADDRESS,
    dim_customers.NATION,
    dim_customers.PHONE_NUMBER,
    dim_customers.ACCOUNT_BALANCE,
    dim_customers.MARKET_SEGMENT,
    dim_customers.LIFETIME_VALUE,
    dim_customers.IS_HIGH_VALUE,
    dim_customers.IS_MID_VALUE,
    dim_customers.IS_LOW_VALUE
  FROM fct_orders
  LEFT JOIN dim_customers
    ON fct_orders.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    COUNT(ORDER_COUNT) AS TOTAL_ORDERS,
    COUNT(NET_ITEM_SALES_AMOUNT) AS LIFETIME_SALES
  FROM join_1
  GROUP BY
    CUSTOMER_KEY
), formula_1 AS (
  SELECT
    *,
    CONCAT(CUSTOMER_KEY)
  FROM aggregate_1
), lifeitme_analysis_sql AS (
  SELECT
    *
  FROM formula_1
)
SELECT
  *
FROM lifeitme_analysis_sql