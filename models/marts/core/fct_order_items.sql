WITH order_items AS (
  SELECT
    *
  FROM {{ ref('order_items') }}
), part_suppliers AS (
  SELECT
    *
  FROM {{ ref('part_suppliers') }}
), join_0aa3 AS (
  SELECT
    part_suppliers.COST AS SUPPLIER_COST,
    order_items.ORDER_ITEM_KEY,
    order_items.ORDER_KEY,
    order_items.ORDER_DATE,
    order_items.CUSTOMER_KEY,
    order_items.PART_KEY,
    order_items.SUPPLIER_KEY,
    order_items.ORDER_ITEM_STATUS_CODE,
    order_items.IS_RETURN,
    order_items.LINE_NUMBER,
    order_items.SHIP_DATE,
    order_items.COMMIT_DATE,
    order_items.RECEIPT_DATE,
    order_items.SHIP_MODE,
    order_items.BASE_PRICE,
    order_items.DISCOUNT_PERCENTAGE,
    order_items.DISCOUNTED_PRICE,
    order_items.TAX_RATE,
    part_suppliers.NATION_KEY,
    order_items.QUANTITY,
    order_items.GROSS_ITEM_SALES_AMOUNT,
    order_items.DISCOUNTED_ITEM_SALES_AMOUNT,
    order_items.ITEM_DISCOUNT_AMOUNT,
    order_items.ITEM_TAX_AMOUNT,
    order_items.NET_ITEM_SALES_AMOUNT
  FROM order_items
  JOIN part_suppliers
    ON order_items.PART_KEY = part_suppliers.PART_KEY
    AND order_items.SUPPLIER_KEY = part_suppliers.SUPPLIER_KEY
), formula_acee AS (
  SELECT
    ORDER_ITEM_KEY,
    ORDER_KEY,
    ORDER_DATE,
    CUSTOMER_KEY,
    PART_KEY,
    SUPPLIER_KEY,
    ORDER_ITEM_STATUS_CODE,
    IS_RETURN,
    LINE_NUMBER,
    SHIP_DATE,
    COMMIT_DATE,
    RECEIPT_DATE,
    SHIP_MODE,
    SUPPLIER_COST,
    BASE_PRICE,
    DISCOUNT_PERCENTAGE,
    DISCOUNTED_PRICE,
    TAX_RATE,
    NATION_KEY,
    QUANTITY,
    GROSS_ITEM_SALES_AMOUNT,
    DISCOUNTED_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT,
    1 AS ORDER_ITEM_COUNT
  FROM join_0aa3
), order_4fc3 AS (
  SELECT
    *
  FROM formula_acee
  ORDER BY
    ORDER_DATE ASC
), fct_order_items AS (
  SELECT
    *
  FROM order_4fc3
)
SELECT
  *
FROM fct_order_items