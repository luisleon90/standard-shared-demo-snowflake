WITH stg_tpch_orders AS (
  /* staging layer for orders data */
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_orders') }}
), order_items AS (
  /* Intermediate model where we calculate item price, discounts and tax. This model is at the order item level. */
  SELECT
    *
  FROM {{ ref('analytics', 'order_items') }}
), rename_1 AS (
  SELECT
    *
    RENAME (STATUS_CODE AS ORDER_STATUS)
  FROM stg_tpch_orders
), join_1 AS (
  SELECT
    *
  FROM order_items
  LEFT JOIN rename_1
    USING (CUSTOMER_KEY, ORDER_KEY, ORDER_DATE)
), minjaes_order_items_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM minjaes_order_items_sql