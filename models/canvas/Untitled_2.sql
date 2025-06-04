WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), fct_order_items AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), join_1 AS (
  SELECT
    fct_orders.GROSS_ITEM_SALES_AMOUNT AS ORDER_GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT AS ORDER_ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT AS ORDER_ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT AS ORDER_NET_ITEM_SALES_AMOUNT,
    fct_order_items.GROSS_ITEM_SALES_AMOUNT AS ITEM_GROSS_ITEM_SALES_AMOUNT,
    fct_order_items.ITEM_DISCOUNT_AMOUNT AS ITEM_ITEM_DISCOUNT_AMOUNT,
    fct_order_items.ITEM_TAX_AMOUNT AS ITEM_ITEM_TAX_AMOUNT,
    fct_order_items.NET_ITEM_SALES_AMOUNT AS ITEM_NET_ITEM_SALES_AMOUNT,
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
    fct_order_items.ORDER_ITEM_KEY,
    fct_order_items.PART_KEY,
    fct_order_items.SUPPLIER_KEY,
    fct_order_items.ORDER_ITEM_STATUS_CODE,
    fct_order_items.IS_RETURN,
    fct_order_items.LINE_NUMBER,
    fct_order_items.SHIP_DATE,
    fct_order_items.COMMIT_DATE,
    fct_order_items.RECEIPT_DATE,
    fct_order_items.SHIP_MODE,
    fct_order_items.SUPPLIER_COST,
    fct_order_items.BASE_PRICE,
    fct_order_items.DISCOUNT_PERCENTAGE,
    fct_order_items.DISCOUNTED_PRICE,
    fct_order_items.TAX_RATE,
    fct_order_items.NATION_KEY,
    fct_order_items.ORDER_ITEM_COUNT,
    fct_order_items.QUANTITY,
    fct_order_items.DISCOUNTED_ITEM_SALES_AMOUNT
  FROM fct_orders
  LEFT JOIN fct_order_items
    ON fct_orders.ORDER_KEY = fct_order_items.ORDER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    ORDER_DATE ASC
), untitled_2_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_2_sql