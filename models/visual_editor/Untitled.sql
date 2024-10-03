WITH order_items AS (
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
), stg_tpch_orders AS (
  SELECT
    ORDER_KEY,
    CUSTOMER_KEY,
    STATUS_CODE,
    TOTAL_PRICE,
    ORDER_DATE,
    ORDER_TIME,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    COMMENT
  FROM {{ ref('stg_tpch_orders') }}
), formula_1 AS (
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
    NET_ITEM_SALES_AMOUNT,
    CASE WHEN order_status_code = 'F' THEN 1 ELSE 0 END AS order_flag_returned
  FROM order_items
), aggregate_1 AS (
  SELECT
    ORDER_KEY AS ORDER_KEY,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS sum_GROSS_ITEM_SALES_AMOUNT,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT
  FROM formula_1
  GROUP BY
    1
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
    stg_tpch_orders.COMMENT,
    aggregate_1.ORDER_KEY AS ORDER_KEY_1
  FROM stg_tpch_orders
  JOIN aggregate_1
    ON stg_tpch_orders.ORDER_KEY = aggregate_1.ORDER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    ORDER_DATE
)
SELECT
  *
FROM order_1