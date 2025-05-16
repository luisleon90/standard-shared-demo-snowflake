WITH stg_tpch_orders AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_orders') }}
), stg_tpch_line_items AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_line_items') }}
), join_1 AS (
  SELECT
    stg_tpch_orders.STATUS_CODE AS ORDER_STATUS_CODE,
    stg_tpch_line_items.STATUS_CODE AS ORDER_ITEM_STATUS_CODE,
    stg_tpch_line_items.ORDER_ITEM_KEY,
    stg_tpch_orders.ORDER_KEY,
    stg_tpch_orders.CUSTOMER_KEY,
    stg_tpch_line_items.PART_KEY,
    stg_tpch_line_items.SUPPLIER_KEY,
    stg_tpch_orders.ORDER_DATE,
    stg_tpch_line_items.IS_RETURN,
    stg_tpch_line_items.LINE_NUMBER,
    stg_tpch_line_items.SHIP_DATE,
    stg_tpch_line_items.COMMIT_DATE,
    stg_tpch_line_items.RECEIPT_DATE,
    stg_tpch_line_items.SHIP_MODE,
    stg_tpch_line_items.EXTENDED_PRICE,
    stg_tpch_line_items.QUANTITY
  FROM stg_tpch_orders
  JOIN stg_tpch_line_items
    ON stg_tpch_orders.ORDER_KEY = stg_tpch_line_items.ORDER_KEY
), formula_1 AS (
  SELECT
    ORDER_ITEM_KEY,
    ORDER_KEY,
    CUSTOMER_KEY,
    PART_KEY,
    SUPPLIER_KEY,
    ORDER_DATE,
    ORDER_STATUS_CODE,
    IS_RETURN,
    LINE_NUMBER,
    ORDER_ITEM_STATUS_CODE,
    SHIP_DATE,
    COMMIT_DATE,
    RECEIPT_DATE,
    SHIP_MODE,
    EXTENDED_PRICE,
    QUANTITY,
    CAST((
      EXTENDED_PRICE / NULLIF(QUANTITY, 0)
    ) /* Calculate base price per item */ AS DECIMAL(16, 3)) AS BASE_PRICE
  FROM join_1
), order_1 AS (
  SELECT
    *
  FROM formula_1
  ORDER BY
    ORDER_DATE ASC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated