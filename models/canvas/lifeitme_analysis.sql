WITH model AS (
  SELECT
    CUSTOMER_KEY,
    ORDER_COUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('analytics', 'fct_orders') }}
), dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), join_1 AS (
  SELECT
    model.CUSTOMER_KEY,
    model.ORDER_COUNT,
    model.NET_ITEM_SALES_AMOUNT,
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
  FROM model
  LEFT JOIN dim_customers
    ON model.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), aggregation AS (
  SELECT
    CUSTOMER_KEY,
    COUNT(NET_ITEM_SALES_AMOUNT) AS Lifetime_Sales
  FROM join_1
  GROUP BY
    CUSTOMER_KEY
), formula AS (
  SELECT
    *,
    CONCAT(CUSTOMER_KEY2)
  FROM aggregation
), lifeitme_analysis_sql AS (
  SELECT
    *
  FROM formula
)
SELECT
  *
FROM lifeitme_analysis_sql