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
), "join" AS (
  SELECT
    stg_tpch_line_items.ORDER_ITEM_KEY,
    stg_tpch_line_items.ORDER_KEY,
    stg_tpch_line_items.PART_KEY,
    stg_tpch_line_items.SUPPLIER_KEY,
    stg_tpch_line_items.LINE_NUMBER,
    stg_tpch_line_items.QUANTITY,
    stg_tpch_line_items.EXTENDED_PRICE,
    stg_tpch_line_items.DISCOUNT_PERCENTAGE,
    stg_tpch_line_items.TAX_RATE,
    stg_tpch_line_items.RETURN_FLAG,
    stg_tpch_line_items.IS_RETURN,
    stg_tpch_line_items.STATUS_CODE,
    stg_tpch_line_items.SHIP_DATE,
    stg_tpch_line_items.COMMIT_DATE,
    stg_tpch_line_items.RECEIPT_DATE,
    stg_tpch_line_items.SHIP_INSTRUCTIONS,
    stg_tpch_line_items.SHIP_MODE,
    stg_tpch_line_items.COMMENT,
    stg_tpch_orders.CUSTOMER_KEY,
    stg_tpch_orders.STATUS_CODE AS STATUS_CODE_1,
    stg_tpch_orders.TOTAL_PRICE,
    stg_tpch_orders.ORDER_DATE,
    stg_tpch_orders.ORDER_TIME,
    stg_tpch_orders.PRIORITY_CODE,
    stg_tpch_orders.CLERK_NAME,
    stg_tpch_orders.SHIP_PRIORITY,
    stg_tpch_orders.COMMENT AS COMMENT_1
  FROM stg_tpch_line_items
  JOIN stg_tpch_orders
    ON stg_tpch_line_items.PART_KEY = stg_tpch_orders.ORDER_KEY
), analyst_orders_sql AS (
  SELECT
    *
  FROM "join"
)
SELECT
  *
FROM analyst_orders_sql