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
    SUPPLIER_COST,
    BASE_PRICE,
    DISCOUNT_PERCENTAGE,
    DISCOUNTED_PRICE,
    TAX_RATE,
    NATION_KEY,
    ORDER_ITEM_COUNT,
    QUANTITY,
    GROSS_ITEM_SALES_AMOUNT,
    DISCOUNTED_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_order_items') }}
), dim_parts AS (
  SELECT
    PART_KEY,
    MANUFACTURER
  FROM {{ ref('dim_parts') }}
), aggregation_2 AS (
  SELECT
    PART_KEY AS PART_KEY,
    MANUFACTURER AS MANUFACTURER
  FROM dim_parts
  GROUP BY
    1,
    2
), join_1 AS (
  SELECT
    aggregation_2.PART_KEY,
    aggregation_2.MANUFACTURER,
    fct_order_items.CUSTOMER_KEY,
    fct_order_items.PART_KEY AS PART_KEY_1,
    fct_order_items.SUPPLIER_KEY
  FROM aggregation_2
  JOIN fct_order_items
    ON aggregation_2.PART_KEY = fct_order_items.PART_KEY
)
SELECT
  *
FROM join_1