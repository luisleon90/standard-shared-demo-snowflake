WITH dim_customers AS (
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
    fct_order_items.SUPPLIER_COST,
    fct_order_items.BASE_PRICE,
    fct_order_items.DISCOUNT_PERCENTAGE,
    fct_order_items.DISCOUNTED_PRICE,
    fct_order_items.TAX_RATE,
    fct_order_items.NATION_KEY,
    fct_order_items.ORDER_ITEM_COUNT,
    fct_order_items.QUANTITY,
    fct_order_items.GROSS_ITEM_SALES_AMOUNT,
    fct_order_items.DISCOUNTED_ITEM_SALES_AMOUNT,
    fct_order_items.ITEM_DISCOUNT_AMOUNT,
    fct_order_items.ITEM_TAX_AMOUNT,
    fct_order_items.NET_ITEM_SALES_AMOUNT,
    dim_customers.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    dim_customers.REGION,
    dim_customers.NAME,
    dim_customers.ADDRESS,
    dim_customers.NATION,
    dim_customers.PHONE_NUMBER,
    dim_customers.ACCOUNT_BALANCE,
    dim_customers.MARKET_SEGMENT,
    dim_customers.LIFETIME_VALUE,
    dim_customers.IS_HIGH_VALUE,
    dim_customers.IS_MID_VALUE,
    dim_customers.IS_LOW_VALUE
  FROM fct_order_items
  JOIN dim_customers
    ON fct_order_items.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    commit_date,
    part_key,
    line_number,
    name,
    net_item_sales_amount,
    customer_key,
    order_key,
    customer_key_1,
    is_low_value,
    is_mid_value,
    is_return,
    item_tax_amount,
    phone_number,
    ship_date,
    gross_item_sales_amount,
    nation,
    is_high_value,
    account_balance,
    nation_key,
    order_item_status_code,
    discount_percentage,
    base_price,
    lifetime_value,
    ship_mode,
    order_date,
    item_discount_amount,
    market_segment,
    order_item_key,
    address,
    discounted_price,
    region,
    quantity,
    order_item_count,
    receipt_date,
    supplier_key,
    discounted_item_sales_amount,
    supplier_cost,
    tax_rate,
    DATEDIFF('day', TO_DATE(ORDERS."15", 'YYYY-MM-DD'), TO_DATE(ORDERS."17", 'YYYY-MM-DD')) AS days_between_order_and_ship
  FROM join_1
), aggregation_1 AS (
  SELECT
    NATION AS NATION,
    AVG(days_between_order_and_ship) AS avg_days_between_order_and_ship
  FROM formula_1
  GROUP BY
    1
)
SELECT
  *
FROM aggregation_1