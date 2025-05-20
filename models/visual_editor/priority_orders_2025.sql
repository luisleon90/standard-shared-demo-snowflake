WITH input_1 AS (
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_orders') }}
), input_2 AS (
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
    BASE_PRICE
  FROM {{ ref('analytics', 'order_items') }}
), join_1 AS (
  SELECT
    *
  FROM input_1
  JOIN input_2
    ON input_1.CUSTOMER_KEY = input_2.CUSTOMER_KEY
), formula AS (
  SELECT
    *,
    CASE WHEN PRIORITY_CODE IN ('1-URGENT', '2-HIGH') THEN TRUE ELSE FALSE END AS PRIORITY_ORDER
  FROM join_1
), "order" AS (
  SELECT
    *
  FROM formula
  ORDER BY
    TOTAL_PRICE ASC
), priority_orders_2025_sql AS (
  SELECT
    *
  FROM "order"
)
SELECT
  *
FROM priority_orders_2025_sql