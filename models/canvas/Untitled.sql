WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_SPENT
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), formula_1 AS (
  SELECT
    CUSTOMER_KEY,
    TOTAL_SPENT,
    CASE
      WHEN TOTAL_SPENT <= 200000
      THEN 'tier1'
      WHEN TOTAL_SPENT > 2000000
      THEN 'tier2'
      WHEN TOTAL_SPENT BETWEEN 1000000 AND 1999999
      THEN 'tier3'
      WHEN TOTAL_SPENT BETWEEN 0 AND 999999
      THEN 'tier4'
    END AS TIER_NAME
  FROM aggregate_1
), order_1 AS (
  SELECT
    *
  FROM formula_1
  ORDER BY
    TOTAL_SPENT DESC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql