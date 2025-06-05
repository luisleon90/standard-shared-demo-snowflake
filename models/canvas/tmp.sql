WITH model AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_order_items') }}
), customer_tier AS (
  /* puts customers into tiers (1-4) */
  SELECT
    *
  FROM {{ ref('analytics', 'customer_tier') }}
), join_1 AS (
  SELECT
    model.ORDER_ITEM_KEY,
    model.ORDER_KEY,
    model.ORDER_DATE,
    model.CUSTOMER_KEY,
    model.SUPPLIER_KEY,
    model.ORDER_ITEM_STATUS_CODE,
    model.BASE_PRICE,
    model.DISCOUNT_PERCENTAGE,
    model.TAX_RATE,
    model.NATION_KEY,
    model.ORDER_ITEM_COUNT,
    model.QUANTITY,
    model.GROSS_ITEM_SALES_AMOUNT,
    model.DISCOUNTED_ITEM_SALES_AMOUNT,
    model.ITEM_DISCOUNT_AMOUNT,
    customer_tier.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    customer_tier.LIFETIME_VALUE,
    customer_tier.TIER_NAME,
    model.LINE_NUMBER
  FROM model
  JOIN customer_tier
    ON model.CUSTOMER_KEY = customer_tier.CUSTOMER_KEY
), tmp_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM tmp_sql