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
), stg_tpch_customers AS (
  SELECT
    customer_key,
    name,
    address,
    nation_key,
    phone_number,
    account_balance,
    market_segment,
    comment
  FROM {{ ref('stg_tpch_customers') }}
), stg_tpch_nations AS (
  SELECT
    nation_key,
    name,
    region_key,
    comment
  FROM {{ ref('stg_tpch_nations') }}
), stg_tpch_regions AS (
  SELECT
    region_key,
    name,
    comment
  FROM {{ ref('stg_tpch_regions') }}
), customer_tier AS (
  SELECT
    customer_key,
    lifetime_value,
    tier_name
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
), join_2 AS (
  SELECT
    stg_tpch_customers.customer_key,
    stg_tpch_customers.name,
    stg_tpch_customers.address,
    stg_tpch_customers.nation_key,
    stg_tpch_customers.phone_number,
    stg_tpch_customers.account_balance,
    stg_tpch_customers.market_segment,
    stg_tpch_customers.comment,
    stg_tpch_nations.nation_key AS nation_key_1,
    stg_tpch_nations.name AS name_1,
    stg_tpch_nations.region_key,
    stg_tpch_nations.comment AS comment_1
  FROM stg_tpch_customers
  JOIN stg_tpch_nations
    ON stg_tpch_customers.nation_key = stg_tpch_nations.nation_key
), join_3 AS (
  SELECT
    join_2.customer_key,
    join_2.name,
    join_2.address,
    join_2.nation_key,
    join_2.phone_number,
    join_2.account_balance,
    join_2.market_segment,
    join_2.comment,
    join_2.nation_key AS nation_key_1,
    join_2.name AS name_1,
    join_2.region_key,
    join_2.comment AS comment_1,
    stg_tpch_regions.region_key AS region_key_1,
    stg_tpch_regions.name AS name_2,
    stg_tpch_regions.comment AS comment_2
  FROM join_2
  JOIN stg_tpch_regions
    ON join_2.region_key = stg_tpch_regions.region_key
), join_4 AS (
  SELECT
    join_3.customer_key,
    join_3.name,
    join_3.address,
    join_3.nation_key,
    join_3.phone_number,
    join_3.account_balance,
    join_3.market_segment,
    join_3.comment,
    join_3.nation_key AS nation_key_1,
    join_3.name AS name_1,
    join_3.region_key,
    join_3.comment AS comment_1,
    join_3.region_key AS region_key_1,
    join_3.name AS name_2,
    join_3.comment AS comment_2,
    customer_tier.customer_key AS customer_key_1,
    customer_tier.lifetime_value,
    customer_tier.tier_name
  FROM join_3
  JOIN customer_tier
    ON join_3.customer_key = customer_tier.customer_key
), formula_1 AS (
  SELECT
    account_balance,
    name,
    lifetime_value,
    market_segment,
    region_key,
    address,
    tier_name,
    customer_key_1,
    comment,
    phone_number,
    customer_key,
    nation_key,
    name AS nation,
    name AS region
  FROM join_4
), order_1 AS (
  SELECT
    *
  FROM formula_1
  ORDER BY
    customer_key
), limit_1 AS (
  SELECT
    *
  FROM order_1
  LIMIT 100
)
SELECT
  *
FROM limit_1