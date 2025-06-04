WITH fct_order_items AS (
  SELECT
    ORDER_ITEM_KEY,
    ORDER_KEY
  FROM {{ ref('fct_order_items') }}
), fct_orders AS (
  SELECT
    ORDER_KEY,
    CUSTOMER_KEY
  FROM {{ ref('fct_orders') }}
), join_1 AS (
  SELECT
    fct_order_items.ORDER_ITEM_KEY,
    fct_orders.ORDER_KEY
  FROM fct_order_items
  LEFT JOIN fct_orders
    ON fct_order_items.ORDER_KEY = fct_orders.ORDER_KEY
), aggregate_1 AS (
  SELECT
    COUNT(ORDER_KEY) AS ORDER_COUNT
  FROM join_1
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    ORDER_ITEM_KEY ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql