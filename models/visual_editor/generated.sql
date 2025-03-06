WITH fct_order_items AS (
  SELECT
    ORDER_ITEM_KEY,
    RECEIPT_DATE,
    SUPPLIER_KEY,
    GROSS_ITEM_SALES_AMOUNT,
    SUPPLIER_COST
  FROM {{ ref('fct_order_items') }}
), dim_suppliers AS (
  SELECT
    SUPPLIER_KEY,
    SUPPLIER_NAME
  FROM {{ ref('dim_suppliers') }}
), join_1 AS (
  SELECT
    fct_order_items.RECEIPT_DATE,
    dim_suppliers.SUPPLIER_NAME,
    fct_order_items.GROSS_ITEM_SALES_AMOUNT,
    fct_order_items.SUPPLIER_COST
  FROM fct_order_items
  LEFT JOIN dim_suppliers
    ON fct_order_items.SUPPLIER_KEY = dim_suppliers.SUPPLIER_KEY
), formula_1 AS (
  SELECT
    SUPPLIER_NAME,
    GROSS_ITEM_SALES_AMOUNT - SUPPLIER_COST AS TOTAL_PROFIT,
    TO_CHAR(RECEIPT_DATE, 'YYYYMM') AS RECEIPT_MONTH
  FROM join_1
), aggregation_1 AS (
  SELECT
    SUPPLIER_NAME,
    RECEIPT_MONTH,
    SUM(TOTAL_PROFIT) AS TOTAL_PROFIT
  FROM formula_1
  GROUP BY
    SUPPLIER_NAME,
    RECEIPT_MONTH
), order_1 AS (
  SELECT
    *
  FROM aggregation_1
  ORDER BY
    RECEIPT_MONTH ASC,
    SUPPLIER_NAME ASC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated