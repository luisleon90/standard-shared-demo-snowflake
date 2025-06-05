WITH fct_order_items AS (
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
    BASE_PRICE,
    DISCOUNT_PERCENTAGE,
    DISCOUNTED_PRICE,
    TAX_RATE,
    QUANTITY,
    GROSS_ITEM_SALES_AMOUNT,
    DISCOUNTED_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_order_items') }}
), fct_orders AS (
  SELECT
    CUSTOMER_KEY AS ORDER_CUSTOMER_KEY,
    GROSS_ITEM_SALES_AMOUNT AS ORDER_GROSS_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT AS ORDER_ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT AS ORDER_ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT AS ORDER_NET_ITEM_SALES_AMOUNT,
    ORDER_KEY,
    ORDER_DATE,
    ORDER_TIME,
    STATUS_CODE,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    ORDER_COUNT,
    RETURN_COUNT
  FROM {{ ref('fct_orders') }}
), join_1 AS (
  SELECT
    fct_orders.STATUS_CODE AS ORDER_STATUS_CODE,
    fct_order_items.ORDER_ITEM_KEY,
    fct_order_items.ORDER_KEY,
    fct_order_items.ORDER_DATE,
    fct_order_items.CUSTOMER_KEY,
    fct_order_items.PART_KEY,
    fct_order_items.SUPPLIER_KEY,
    fct_order_items.ORDER_ITEM_STATUS_CODE,
    fct_order_items.IS_RETURN,
    fct_order_items.LINE_NUMBER,
    fct_order_items.SHIP_DATE,
    fct_order_items.COMMIT_DATE,
    fct_order_items.RECEIPT_DATE,
    fct_order_items.SHIP_MODE,
    fct_order_items.BASE_PRICE,
    fct_order_items.DISCOUNT_PERCENTAGE,
    fct_order_items.DISCOUNTED_PRICE,
    fct_order_items.TAX_RATE,
    fct_order_items.QUANTITY,
    fct_order_items.GROSS_ITEM_SALES_AMOUNT,
    fct_order_items.DISCOUNTED_ITEM_SALES_AMOUNT,
    fct_order_items.ITEM_DISCOUNT_AMOUNT,
    fct_order_items.ITEM_TAX_AMOUNT,
    fct_order_items.NET_ITEM_SALES_AMOUNT,
    fct_orders.ORDER_TIME,
    fct_orders.PRIORITY_CODE,
    fct_orders.CLERK_NAME,
    fct_orders.SHIP_PRIORITY,
    fct_orders.ORDER_COUNT,
    fct_orders.RETURN_COUNT,
    fct_orders.ORDER_GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ORDER_ITEM_DISCOUNT_AMOUNT,
    fct_orders.ORDER_ITEM_TAX_AMOUNT,
    fct_orders.ORDER_NET_ITEM_SALES_AMOUNT
  FROM fct_order_items
  LEFT JOIN fct_orders
    ON fct_order_items.ORDER_KEY = fct_orders.ORDER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    ORDER_DATE ASC
), arne_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM arne_sql