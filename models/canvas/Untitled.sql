WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT,
    ORDER_KEY
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_LIFETIME_VALUE,
    COUNT(ORDER_KEY) AS TOTAL_ORDERS
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), formula_1 AS (
  SELECT
    CUSTOMER_KEY,
    CASE
      WHEN TOTAL_LIFETIME_VALUE <= 200000
      THEN 'tier1'
      WHEN TOTAL_LIFETIME_VALUE > 2000000
      THEN 'tier2'
      WHEN TOTAL_LIFETIME_VALUE BETWEEN 1000000 AND 1999999
      THEN 'tier3'
      WHEN TOTAL_LIFETIME_VALUE BETWEEN 0 AND 999999
      THEN 'tier4'
    END AS TIER_NAME
  FROM aggregate_1
), join_1 AS (
  SELECT
    aggregate_1.CUSTOMER_KEY,
    aggregate_1.TOTAL_LIFETIME_VALUE,
    aggregate_1.TOTAL_ORDERS,
    formula_1.TIER_NAME
  FROM aggregate_1
  LEFT JOIN formula_1
    ON aggregate_1.CUSTOMER_KEY = formula_1.CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    CUSTOMER_KEY ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql