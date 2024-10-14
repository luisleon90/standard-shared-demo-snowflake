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
), dim_customers_v2 AS (
  SELECT
    CUSTOMER_KEY,
    REGION,
    NAME,
    ADDRESS,
    NATION,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    LIFETIME_VALUE,
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
  FROM {{ ref('dim_customers') }}
), join_1 AS (
  SELECT
    dim_customers_v2.NAME,
    dim_customers_v2.ADDRESS,
    dim_customers_v2.PHONE_NUMBER,
    fct_order_items.NET_ITEM_SALES_AMOUNT
  FROM dim_customers_v2
  JOIN fct_order_items
    ON dim_customers_v2.CUSTOMER_KEY = fct_order_items.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    name,
    phone_number,
    address,
    net_item_sales_amount,
    SUM(
      CASE
        WHEN DAY(LAST_DAY(CAST(order_date AS DATE))) = DAY(order_date)
        THEN number_orders
        ELSE 0
      END
    ) AS sum_last_day_month_orders
  FROM join_1
)
SELECT
  *
FROM formula_1