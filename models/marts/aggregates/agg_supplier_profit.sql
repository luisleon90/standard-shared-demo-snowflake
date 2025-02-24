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
    TO_CHAR(RECEIPT_DATE, 'YYYYMM') AS RECEIPT_MONTHID
  FROM fct_order_items
), join_1 AS (
  SELECT
    formula_1.SUPPLIER_COST AS TOTAL_EXPENSE,
    formula_1.GROSS_ITEM_SALES_AMOUNT AS TOTAL_REVENUE,
    dim_suppliers.SUPPLIER_NAME,
    dim_suppliers.NATION,
    dim_suppliers.REGION,
    formula_1.RECEIPT_DATE,
    formula_1.RECEIPT_MONTHID
  FROM formula_1
  LEFT JOIN dim_suppliers
    ON formula_1.SUPPLIER_KEY = dim_suppliers.SUPPLIER_KEY
), formula_2 AS (
  SELECT
    *,
    TOTAL_REVENUE - TOTAL_EXPENSE AS TOTAL_PROFIT
  FROM join_1
), aggregation_1 AS (
  SELECT
    SUPPLIER_NAME,
    RECEIPT_MONTHID,
    SUM(TOTAL_PROFIT) AS TOTAL_PROFIT_SUM
  FROM formula_2
  GROUP BY
    SUPPLIER_NAME,
    RECEIPT_MONTHID
), agg_supplier_profit_sql AS (
  SELECT
    *
  FROM aggregation_1
)
SELECT
  *
FROM agg_supplier_profit_sql