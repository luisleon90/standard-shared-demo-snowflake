WITH input_1 AS (
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_orders') }}
), input_2 AS (
  SELECT
    *
  FROM {{ ref('analytics', 'order_items') }}
), join_1 AS (
  SELECT
    input_1.ORDER_KEY,
    input_1.CUSTOMER_KEY,
    input_1.STATUS_CODE,
    input_1.TOTAL_PRICE,
    input_1.ORDER_DATE,
    input_1.ORDER_TIME,
    input_1.PRIORITY_CODE,
    input_2.ORDER_ITEM_KEY,
    input_2.ORDER_KEY AS ORDER_KEY_1,
    input_2.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    input_2.PART_KEY,
    input_2.SUPPLIER_KEY,
    input_2.EXTENDED_PRICE,
    input_2.QUANTITY,
    input_2.BASE_PRICE
  FROM input_1
  JOIN input_2
    ON input_1.CUSTOMER_KEY = input_2.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    *,
    CASE WHEN PRIORITY_CODE IN ('1-URGENT', '2-HIGH') THEN TRUE ELSE FALSE END AS PRIORITY_ORDER,
    DATE_PART(YEAR, ORDER_DATE) AS ORDER_YEAR
  FROM join_1
), filter_1 AS (
  SELECT
    *
  FROM formula_1
  WHERE
    PRIORITY_ORDER = 'true' AND ORDER_YEAR = '2025'
), order_1 AS (
  SELECT
    *
  FROM filter_1
  ORDER BY
    EXTENDED_PRICE DESC
), priority_orders_2025_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM priority_orders_2025_sql