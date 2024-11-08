WITH customer_tier AS (
  SELECT
    CUSTOMER_KEY,
    LIFETIME_VALUE,
    TIER_NAME
  FROM {{ ref('customer_tier') }}
), fct_orders AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    CUSTOMER_KEY,
    CLERK_NAME,
    SHIP_PRIORITY,
    ORDER_COUNT,
    RETURN_COUNT,
    GROSS_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), join_1 AS (
  SELECT
    fct_orders.ORDER_KEY,
    fct_orders.ORDER_DATE,
    fct_orders.CUSTOMER_KEY,
    fct_orders.SHIP_PRIORITY,
    fct_orders.ORDER_COUNT,
    fct_orders.RETURN_COUNT,
    fct_orders.GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT,
    customer_tier.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    customer_tier.LIFETIME_VALUE,
    customer_tier.TIER_NAME
  FROM fct_orders
  JOIN customer_tier
    ON fct_orders.CUSTOMER_KEY = customer_tier.CUSTOMER_KEY
)
SELECT
  *
FROM join_1