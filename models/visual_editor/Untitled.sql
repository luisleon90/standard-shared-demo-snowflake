WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), aggregation_1 AS (
  SELECT
    ORDER_DATE,
    SUM(NET_ITEM_SALES_AMOUNT) AS daily_revenue,
    COUNT(ORDER_KEY) AS order_count
  FROM fct_orders
  GROUP BY
    ORDER_DATE
), filter_1 AS (
  SELECT
    *
  FROM aggregation_1
  WHERE
    ORDER_DATE > '2025-01-01'
)
SELECT
  *
FROM filter_1