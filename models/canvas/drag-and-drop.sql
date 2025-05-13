WITH fct_orders AS (
  /* orders fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), drag_and_drop_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM drag_and_drop_sql