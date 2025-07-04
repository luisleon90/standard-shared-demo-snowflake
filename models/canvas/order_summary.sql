WITH input AS (
  SELECT
    ORDER_KEY,
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregation AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT,
    COUNT(ORDER_KEY) AS count_ORDER_KEY
  FROM input
  GROUP BY
    CUSTOMER_KEY
), order_summary_sql AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM order_summary_sql