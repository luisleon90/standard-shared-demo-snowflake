WITH order_items AS (
  SELECT
    *
  FROM {{ ref('order_items') }}
), stg_tpch_regions AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_regions') }}
), join_1 AS (
  SELECT
    stg_tpch_regions.NAME AS REGION_NAME,
    stg_tpch_regions.REGION_KEY,
    order_items.ORDER_KEY,
    order_items.GROSS_ITEM_SALES_AMOUNT
  FROM order_items
  LEFT JOIN stg_tpch_regions
    ON order_items.SUPPLIER_KEY = stg_tpch_regions.REGION_KEY
), aggregate_1 AS (
  SELECT
    REGION_KEY,
    REGION_NAME,
    COUNT(ORDER_KEY) AS TOTAL_ORDERS,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_SALES_AMOUNT
  FROM join_1
  GROUP BY
    REGION_KEY,
    REGION_NAME
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_SALES_AMOUNT DESC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated