WITH fct_order_items AS (
  SELECT
    ORDER_DATE,
    RECEIPT_DATE,
    SUPPLIER_KEY,
    GROSS_ITEM_SALES_AMOUNT,
    SUPPLIER_COST,
    QUANTITY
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
    fct_order_items.SUPPLIER_COST,
    fct_order_items.QUANTITY
  FROM fct_order_items
  LEFT JOIN dim_suppliers
    ON fct_order_items.SUPPLIER_KEY = dim_suppliers.SUPPLIER_KEY
), formula_1 AS (
  SELECT
    SUPPLIER_NAME,
    DATE_TRUNC('MONTH', RECEIPT_DATE) AS RECEIPT_MONTH,
    GROSS_ITEM_SALES_AMOUNT - (
      SUPPLIER_COST * QUANTITY
    ) AS TOTAL_PROFIT
  FROM join_1
), aggregate_1 AS (
  SELECT
    RECEIPT_MONTH,
    SUPPLIER_NAME,
    SUM(TOTAL_PROFIT) AS TOTAL_PROFIT
  FROM formula_1
  GROUP BY
    RECEIPT_MONTH,
    SUPPLIER_NAME
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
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