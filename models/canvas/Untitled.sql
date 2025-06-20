WITH fct_order_items AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), region_data AS (
  SELECT
    *
  FROM ANALYTICS.PROD.REGION_DATA
), join_1 AS (
  SELECT
    fct_order_items.ORDER_ITEM_KEY,
    fct_order_items.ORDER_DATE,
    fct_order_items.GROSS_ITEM_SALES_AMOUNT,
    region_data.REGION
  FROM fct_order_items
  LEFT JOIN region_data
    ON fct_order_items.SOME_KEY = region_data.SOME_KEY
), aggregate_1 AS (
  SELECT
    REGION,
    COUNT(ORDER_ITEM_KEY) AS TOTAL_ORDERS,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_SALES
  FROM join_1
  GROUP BY
    REGION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_SALES DESC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql