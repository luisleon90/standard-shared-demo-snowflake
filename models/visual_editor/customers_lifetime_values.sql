WITH dim_customers_v2 AS (
  SELECT
    CUSTOMER_KEY,
    NAME,
    PHONE_NUMBER
  FROM {{ ref('dim_customers') }}
), fct_order_items AS (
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
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY AS CUSTOMER_KEY,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS GROSS_ITEM_SALES_AMOUNT,
    SUM(ORDER_ITEM_COUNT) AS ORDER_ITEM_COUNT
  FROM fct_order_items
  GROUP BY
    1
), join_1 AS (
  SELECT
    dim_customers_v2.NAME,
    aggregate_1.GROSS_ITEM_SALES_AMOUNT,
    aggregate_1.ORDER_ITEM_COUNT
  FROM dim_customers_v2
  LEFT JOIN aggregate_1
    ON dim_customers_v2.CUSTOMER_KEY = aggregate_1.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    name,
    order_item_count,
    gross_item_sales_amount,
    CASE
      WHEN ORDER_ITEM_COUNT BETWEEN 0 AND 10
      THEN 'New Customer'
      WHEN ORDER_ITEM_COUNT BETWEEN 10 AND 50
      THEN 'Recurring Customer'
      ELSE 'Super Customer'
    END AS CUSTOMER_TYPE
  FROM join_1
)
SELECT
  *
FROM formula_1