WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), order_items AS (
  SELECT
    ORDER_ITEM_KEY,
    ORDER_KEY,
    CUSTOMER_KEY,
    PART_KEY,
    SUPPLIER_KEY,
    ORDER_DATE,
    ORDER_STATUS_CODE,
    IS_RETURN,
    LINE_NUMBER,
    ORDER_ITEM_STATUS_CODE,
    SHIP_DATE,
    COMMIT_DATE,
    RECEIPT_DATE,
    SHIP_MODE,
    EXTENDED_PRICE,
    QUANTITY,
    BASE_PRICE,
    DISCOUNT_PERCENTAGE,
    DISCOUNTED_PRICE,
    GROSS_ITEM_SALES_AMOUNT,
    DISCOUNTED_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    TAX_RATE,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('order_items') }}
), join_1 AS (
  SELECT
    fct_orders.ORDER_KEY,
    fct_orders.ORDER_DATE,
    fct_orders.ORDER_TIME,
    fct_orders.CUSTOMER_KEY,
    fct_orders.STATUS_CODE,
    fct_orders.PRIORITY_CODE,
    fct_orders.CLERK_NAME,
    fct_orders.SHIP_PRIORITY,
    fct_orders.ORDER_COUNT,
    fct_orders.RETURN_COUNT,
    fct_orders.GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT,
    order_items.ORDER_ITEM_KEY,
    order_items.PART_KEY,
    order_items.SUPPLIER_KEY,
    order_items.IS_RETURN,
    order_items.LINE_NUMBER,
    order_items.SHIP_DATE,
    order_items.COMMIT_DATE,
    order_items.RECEIPT_DATE,
    order_items.SHIP_MODE,
    order_items.EXTENDED_PRICE,
    order_items.QUANTITY,
    order_items.BASE_PRICE,
    order_items.DISCOUNT_PERCENTAGE,
    order_items.DISCOUNTED_PRICE,
    order_items.GROSS_ITEM_SALES_AMOUNT AS GROSS_ITEM_SALES_AMOUNT_1,
    order_items.DISCOUNTED_ITEM_SALES_AMOUNT,
    order_items.ITEM_DISCOUNT_AMOUNT AS ITEM_DISCOUNT_AMOUNT_1,
    order_items.TAX_RATE,
    order_items.ITEM_TAX_AMOUNT AS ITEM_TAX_AMOUNT_1,
    order_items.NET_ITEM_SALES_AMOUNT AS NET_ITEM_SALES_AMOUNT_1
  FROM fct_orders
  LEFT JOIN order_items
    ON fct_orders.ORDER_KEY = order_items.ORDER_KEY
), aleks_sql AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    ORDER_TIME,
    CUSTOMER_KEY,
    STATUS_CODE,
    SHIP_PRIORITY,
    ORDER_COUNT,
    RETURN_COUNT,
    GROSS_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT,
    ORDER_ITEM_STATUS_CODE,
    ORDER_ITEM_KEY,
    PART_KEY,
    SUPPLIER_KEY,
    IS_RETURN,
    LINE_NUMBER,
    SHIP_DATE,
    COMMIT_DATE,
    RECEIPT_DATE,
    SHIP_MODE,
    EXTENDED_PRICE,
    QUANTITY,
    BASE_PRICE,
    DISCOUNT_PERCENTAGE,
    DISCOUNTED_PRICE,
    DISCOUNTED_ITEM_SALES_AMOUNT,
    TAX_RATE
  FROM join_1
)
SELECT
  *
FROM aleks_sql