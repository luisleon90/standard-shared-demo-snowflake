WITH fct_orders AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    ORDER_TIME,
    CUSTOMER_KEY,
    STATUS_CODE,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    ORDER_COUNT,
    RETURN_COUNT,
    GROSS_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), customer_tier AS (
  SELECT
    CUSTOMER_KEY,
    LIFETIME_VALUE,
    TIER_NAME
  FROM {{ ref('customer_tier') }}
), join_1 AS (
  SELECT
    customer_tier.CUSTOMER_KEY,
    customer_tier.LIFETIME_VALUE,
    customer_tier.TIER_NAME,
    fct_orders.ORDER_KEY,
    fct_orders.ORDER_DATE,
    fct_orders.ORDER_TIME,
    fct_orders.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    fct_orders.STATUS_CODE,
    fct_orders.PRIORITY_CODE,
    fct_orders.CLERK_NAME,
    fct_orders.SHIP_PRIORITY,
    fct_orders.ORDER_COUNT,
    fct_orders.RETURN_COUNT,
    fct_orders.GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT
  FROM customer_tier
  JOIN fct_orders
    ON customer_tier.CUSTOMER_KEY = fct_orders.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    item_discount_amount,
    status_code,
    tier_name,
    customer_key,
    order_time,
    priority_code,
    order_count,
    gross_item_sales_amount,
    clerk_name,
    item_tax_amount,
    lifetime_value,
    customer_key_1,
    order_date,
    ship_priority,
    order_key,
    net_item_sales_amount,
    return_count,
    COALESCE(lifetime_value, 0) AS lifetime_value_not_null
  FROM join_1
)
SELECT
  *
FROM formula_1