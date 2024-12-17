WITH stg_tpch_line_items AS (
  SELECT
    ORDER_ITEM_KEY,
    ORDER_KEY,
    PART_KEY,
    SUPPLIER_KEY,
    LINE_NUMBER,
    QUANTITY,
    EXTENDED_PRICE,
    DISCOUNT_PERCENTAGE,
    TAX_RATE,
    RETURN_FLAG,
    IS_RETURN,
    STATUS_CODE,
    SHIP_DATE,
    COMMIT_DATE,
    RECEIPT_DATE,
    SHIP_INSTRUCTIONS,
    SHIP_MODE,
    COMMENT
  FROM {{ ref('stg_tpch_line_items') }}
), stg_tpch_orders AS (
  SELECT
    ORDER_KEY,
    CUSTOMER_KEY,
    STATUS_CODE,
    TOTAL_PRICE,
    ORDER_DATE,
    ORDER_TIME,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    COMMENT
  FROM {{ ref('stg_tpch_orders') }}
), join_1 AS (
  SELECT
    stg_tpch_orders.ORDER_KEY,
    stg_tpch_orders.CUSTOMER_KEY,
    stg_tpch_orders.STATUS_CODE,
    stg_tpch_orders.TOTAL_PRICE,
    stg_tpch_orders.ORDER_DATE,
    stg_tpch_orders.ORDER_TIME,
    stg_tpch_orders.PRIORITY_CODE,
    stg_tpch_orders.CLERK_NAME,
    stg_tpch_orders.SHIP_PRIORITY,
    stg_tpch_orders.COMMENT,
    stg_tpch_line_items.ORDER_ITEM_KEY,
    stg_tpch_line_items.ORDER_KEY AS ORDER_KEY_1,
    stg_tpch_line_items.PART_KEY,
    stg_tpch_line_items.SUPPLIER_KEY,
    stg_tpch_line_items.LINE_NUMBER,
    stg_tpch_line_items.QUANTITY,
    stg_tpch_line_items.EXTENDED_PRICE,
    stg_tpch_line_items.DISCOUNT_PERCENTAGE,
    stg_tpch_line_items.TAX_RATE,
    stg_tpch_line_items.RETURN_FLAG,
    stg_tpch_line_items.IS_RETURN,
    stg_tpch_line_items.STATUS_CODE AS STATUS_CODE_1,
    stg_tpch_line_items.SHIP_DATE,
    stg_tpch_line_items.COMMIT_DATE,
    stg_tpch_line_items.RECEIPT_DATE,
    stg_tpch_line_items.SHIP_INSTRUCTIONS,
    stg_tpch_line_items.SHIP_MODE,
    stg_tpch_line_items.COMMENT AS COMMENT_1
  FROM stg_tpch_orders
  LEFT JOIN stg_tpch_line_items
    ON stg_tpch_orders.ORDER_KEY = stg_tpch_line_items.ORDER_KEY
), aggregation_1 AS (
  SELECT
    COUNT(DISTINCT ORDER_ITEM_KEY) AS countd_ORDER_ITEM_KEY,
    ORDER_KEY
  FROM join_1
  GROUP BY
    ORDER_KEY
), formula_1 AS (
  SELECT
    *,
    COUNT(DISTINCT ORDER_ITEM_KEY) AS unique_line_items_per_order
  FROM join_1
)
SELECT
  *
FROM formula_1