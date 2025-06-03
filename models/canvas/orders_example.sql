WITH stg_tpch_line_items AS (
  /* staging layer for line items data - Edited for visual editor */
  SELECT
    ORDER_ITEM_KEY,
    ORDER_KEY,
    EXTENDED_PRICE
  FROM {{ ref('analytics', 'stg_tpch_line_items') }}
), order_ite AS (
  /* staging layer for orders data */
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_orders') }}
), order_join AS (
  SELECT
    order_ite.ORDER_KEY,
    order_ite.CUSTOMER_KEY,
    order_ite.STATUS_CODE,
    order_ite.TOTAL_PRICE,
    order_ite.ORDER_DATE,
    order_ite.ORDER_TIME,
    order_ite.PRIORITY_CODE,
    order_ite.CLERK_NAME,
    order_ite.SHIP_PRIORITY,
    order_ite.COMMENT,
    stg_tpch_line_items.ORDER_ITEM_KEY,
    stg_tpch_line_items.EXTENDED_PRICE
  FROM order_ite
  LEFT JOIN stg_tpch_line_items
    ON order_ite.ORDER_KEY = stg_tpch_line_items.ORDER_KEY
), deal_size AS (
  SELECT
    *,
    CASE WHEN TOTAL_PRICE < 100000 THEN 'SMALL' ELSE 'BIG' END AS deal_size_category
  FROM order_join
), orders_example_sql AS (
  SELECT
    *
  FROM deal_size
)
SELECT
  *
FROM orders_example_sql