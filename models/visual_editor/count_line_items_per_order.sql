WITH stg_tpch_line_items AS (
  SELECT
    ORDER_ITEM_KEY,
    ORDER_KEY AS line_items_order_key
  FROM {{ ref('stg_tpch_line_items') }}
), stg_tpch_orders AS (
  SELECT
    ORDER_KEY AS orders_order_key
  FROM {{ ref('stg_tpch_orders') }}
), join_1 AS (
  SELECT
    *
  FROM stg_tpch_orders
  LEFT JOIN stg_tpch_line_items
    ON stg_tpch_orders.orders_order_key = stg_tpch_line_items.line_items_order_key
), aggregation_1 AS (
  SELECT
    orders_order_key,
    COUNT(line_items_order_key) AS count_line_items_order_key
  FROM join_1
  GROUP BY
    orders_order_key
)
SELECT
  *
FROM aggregation_1