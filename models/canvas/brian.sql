WITH fct_order_items AS (
  /* order items fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_order_items') }}
), fct_orders AS (
  /* orders fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), join_1 AS (
  SELECT
    *
  FROM fct_order_items
  LEFT JOIN fct_orders
    ON fct_order_items.ORDER_KEY = fct_orders.ORDER_KEY
), brian_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM brian_sql