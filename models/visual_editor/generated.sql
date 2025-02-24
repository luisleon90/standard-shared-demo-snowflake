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
    DATE_PART(YEAR, RECEIPT_DATE) * 100 + DATE_PART(MONTH, RECEIPT_DATE) AS RECEIPT_MONTHID
  FROM fct_order_items
), join_1 AS (
  SELECT
    formula_1.ORDER_ITEM_KEY,
    formula_1.ORDER_KEY,
    formula_1.ORDER_DATE,
    formula_1.CUSTOMER_KEY,
    formula_1.PART_KEY,
    formula_1.SUPPLIER_KEY,
    formula_1.ORDER_ITEM_STATUS_CODE,
    formula_1.IS_RETURN,
    formula_1.LINE_NUMBER,
    formula_1.SHIP_DATE,
    formula_1.COMMIT_DATE,
    formula_1.RECEIPT_DATE,
    formula_1.SHIP_MODE,
    formula_1.SUPPLIER_COST,
    formula_1.BASE_PRICE,
    formula_1.DISCOUNT_PERCENTAGE,
    formula_1.DISCOUNTED_PRICE,
    formula_1.TAX_RATE,
    formula_1.NATION_KEY,
    formula_1.ORDER_ITEM_COUNT,
    formula_1.QUANTITY,
    formula_1.GROSS_ITEM_SALES_AMOUNT,
    formula_1.DISCOUNTED_ITEM_SALES_AMOUNT,
    formula_1.ITEM_DISCOUNT_AMOUNT,
    formula_1.ITEM_TAX_AMOUNT,
    formula_1.NET_ITEM_SALES_AMOUNT,
    formula_1.RECEIPT_MONTHID,
    dim_suppliers.SUPPLIER_NAME
  FROM formula_1
  JOIN dim_suppliers
    ON formula_1.SUPPLIER_KEY = dim_suppliers.SUPPLIER_KEY
), formula_2 AS (
  SELECT
    *,
    GROSS_ITEM_SALES_AMOUNT - SUPPLIER_COST AS TOTAL_PROFIT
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
), generated AS (
  SELECT
    *
  FROM aggregation_1
)
SELECT
  *
FROM generated