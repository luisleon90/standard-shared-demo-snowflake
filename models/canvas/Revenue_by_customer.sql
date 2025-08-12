WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_REVENUE
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_REVENUE DESC
), revenue_by_customer AS (
  SELECT
    CUSTOMER_KEY,
    TOTAL_REVENUE
  FROM order_1
)
SELECT
  *
FROM revenue_by_customer