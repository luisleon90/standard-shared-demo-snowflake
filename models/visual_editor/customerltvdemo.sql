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
), aggregate_1 AS (
  SELECT
    TIER_NAME AS TIER_NAME,
    LIFETIME_VALUE AS LIFETIME_VALUE
  FROM join_1
  GROUP BY
    1,
    2
)
SELECT
  *
FROM aggregate_1