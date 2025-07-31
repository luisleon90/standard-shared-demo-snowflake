WITH fct_order_items AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), dim_suppliers AS (
  SELECT
    *
  FROM {{ ref('dim_suppliers') }}
), formula_1 AS (
  SELECT
    *,
    NET_ITEM_SALES_AMOUNT - SUPPLIER_COST * QUANTITY AS AGG_TOTAL_PROFIT_INPUT
  FROM fct_order_items
), rename_2 AS (
  SELECT
    *
    RENAME (SUPPLIER_KEY AS DIM_SUPPLIERS_SUPPLIER_KEY)
  FROM dim_suppliers
), aggregate_1 AS (
  SELECT
    SUPPLIER_KEY,
    SUM(AGG_TOTAL_PROFIT_INPUT) AS TOTAL_PROFIT
  FROM formula_1
  GROUP BY
    SUPPLIER_KEY
), rename_1 AS (
  SELECT
    SUPPLIER_KEY AS SUPPLIER_PROFIT_SUPPLIER_KEY,
    TOTAL_PROFIT
  FROM aggregate_1
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON SUPPLIER_PROFIT.SUPPLIER_PROFIT_SUPPLIER_KEY = DIM_SUPPLIERS.SUPPLIER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    TOTAL_PROFIT DESC
), untitled_sql AS (
  SELECT
    SUPPLIER_NAME,
    TOTAL_PROFIT
  FROM order_1
)
SELECT
  *
FROM untitled_sql