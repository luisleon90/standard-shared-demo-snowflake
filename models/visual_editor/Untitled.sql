WITH stg_tpch_orders AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_orders') }}
), order_items AS (
  SELECT
    *
  FROM {{ ref('order_items') }}
), join_1 AS (
  SELECT
    stg_tpch_orders.ORDER_KEY,
    stg_tpch_orders.CUSTOMER_KEY,
    stg_tpch_orders.STATUS_CODE,
    stg_tpch_orders.TOTAL_PRICE,
    stg_tpch_orders.ORDER_DATE,
    stg_tpch_orders.ORDER_TIME,
    stg_tpch_orders.PRIORITY_CODE,
    stg_tpch_orders.CLERK_NAME,
    stg_tpch_orders.SHIP_PRIORITY,
    order_items.ORDER_ITEM_KEY,
    order_items.ORDER_KEY AS ORDER_KEY_1,
    order_items.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    order_items.PART_KEY,
    order_items.SUPPLIER_KEY,
    order_items.ORDER_STATUS_CODE,
    order_items.IS_RETURN,
    order_items.ORDER_ITEM_STATUS_CODE,
    order_items.EXTENDED_PRICE,
    order_items.QUANTITY,
    order_items.BASE_PRICE,
    order_items.GROSS_ITEM_SALES_AMOUNT,
    order_items.DISCOUNTED_ITEM_SALES_AMOUNT,
    order_items.ITEM_DISCOUNT_AMOUNT,
    order_items.NET_ITEM_SALES_AMOUNT
  FROM stg_tpch_orders
  JOIN order_items
    ON stg_tpch_orders.CUSTOMER_KEY = order_items.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    *,
    YEAR(ORDER_DATE) = 2025 AS is_2025_order
  FROM join_1
), filter_1 AS (
  SELECT
    *
  FROM formula_1
  WHERE
    is_2025_order = 'true'
), order_1 AS (
  SELECT
    *
  FROM filter_1
  ORDER BY
    BASE_PRICE DESC
)
SELECT
  *
FROM order_1