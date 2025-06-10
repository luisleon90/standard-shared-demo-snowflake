WITH stg_tpch_customers AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_customers') }}
), stg_tpch_nations AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_nations') }}
), stg_tpch_regions AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_regions') }}
), customer_tier AS (
  SELECT
    *
  FROM {{ ref('customer_tier') }}
), join_cae7 AS (
  SELECT
    stg_tpch_nations.NAME AS NATION,
    stg_tpch_customers.CUSTOMER_KEY,
    stg_tpch_customers.NAME,
    stg_tpch_customers.ADDRESS,
    stg_tpch_customers.PHONE_NUMBER,
    stg_tpch_customers.ACCOUNT_BALANCE,
    stg_tpch_customers.MARKET_SEGMENT,
    stg_tpch_nations.REGION_KEY
  FROM stg_tpch_customers
  JOIN stg_tpch_nations
    ON stg_tpch_customers.NATION_KEY = stg_tpch_nations.NATION_KEY
), join_092c AS (
  SELECT
    join_cae7.NATION,
    stg_tpch_regions.NAME AS REGION,
    join_cae7.CUSTOMER_KEY,
    join_cae7.NAME,
    join_cae7.ADDRESS,
    join_cae7.PHONE_NUMBER,
    join_cae7.ACCOUNT_BALANCE,
    join_cae7.MARKET_SEGMENT
  FROM join_cae7
  JOIN stg_tpch_regions
    ON join_cae7.REGION_KEY = stg_tpch_regions.REGION_KEY
), join_85ba AS (
  SELECT
    join_092c.NATION,
    join_092c.REGION,
    join_092c.CUSTOMER_KEY,
    join_092c.NAME,
    join_092c.ADDRESS,
    join_092c.PHONE_NUMBER,
    join_092c.ACCOUNT_BALANCE,
    join_092c.MARKET_SEGMENT,
    customer_tier.LIFETIME_VALUE,
    customer_tier.TIER_NAME
  FROM join_092c
  LEFT JOIN customer_tier
    ON join_092c.CUSTOMER_KEY = customer_tier.CUSTOMER_KEY
), order_054e AS (
  SELECT
    *
  FROM join_85ba
  ORDER BY
    CUSTOMER_KEY ASC
), dim_customers_v1 AS (
  SELECT
    *
  FROM order_054e
)
SELECT
  *
FROM dim_customers_v1