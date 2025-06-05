WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), dim_customers AS (
  /* Customer dimensions table */
  SELECT
    CUSTOMER_KEY,
    REGION,
    NATION
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), filter_1 AS (
  SELECT
    *
  FROM fct_orders
  WHERE
    PRIORITY_CODE = '1-URGENT'
), formula_1 AS (
  SELECT
    *,
    DATE_TRUNC('MONTH', ORDER_DATE) AS ORDER_MONTH
  FROM filter_1
), "join" AS (
  SELECT
    *
  FROM formula_1
  JOIN dim_customers
    ON formula_1.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    ORDER_MONTH,
    REGION,
    NATION,
    COUNT(ORDER_KEY) AS URGENT_ORDER_COUNT,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_NET_SALES
  FROM "join"
  GROUP BY
    ORDER_MONTH,
    REGION,
    NATION
), urgent_month_region AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM urgent_month_region