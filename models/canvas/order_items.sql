WITH stg_tpch_line_items AS (
  /* staging layer for line items data */
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_line_items') }}
), stg_tpch_orders AS (
  /* staging layer for orders data */
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_orders') }}
), join_1 AS (
  SELECT
    *
  FROM stg_tpch_line_items
  JOIN stg_tpch_orders
    ON stg_tpch_line_items.ORDER_KEY = stg_tpch_orders.ORDER_KEY
), formula_1 AS (
  SELECT
    *,
    (
      EXTENDED_PRICE / NULLIF(QUANTITY, 0)
    ) AS base_price
  FROM join_1
), order_items_sql AS (
  SELECT
    *
  FROM formula_1
)
SELECT
  *
FROM order_items_sql