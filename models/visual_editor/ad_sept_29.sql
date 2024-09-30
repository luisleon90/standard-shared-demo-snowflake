WITH dim_customers_v2 AS (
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
), join_1 AS (
  SELECT
    fct_order_items.ORDER_DATE,
    fct_order_items.SHIP_DATE,
    fct_order_items.QUANTITY,
    dim_customers_v2.NATION
  FROM fct_order_items
  JOIN dim_customers_v2
    ON fct_order_items.CUSTOMER_KEY = dim_customers_v2.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    order_date,
    quantity,
    nation,
    ship_date,
    DATEDIFF(day, order_date, SHIP_DATE) AS days_between_order_and_ship
  FROM join_1
), aggregate_1 AS (
  SELECT
    NATION AS NATION,
    days_between_order_and_ship AS days_between_order_and_ship,
    AVG(days_between_order_and_ship) AS avg_days_between_order_and_ship
  FROM formula_1
  GROUP BY
    1,
    2
)
SELECT
  *
FROM aggregate_1