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
), join_e7bf AS (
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
), join_6774 AS (
  SELECT
    join_e7bf.NATION,
    stg_tpch_regions.NAME AS REGION,
    join_e7bf.CUSTOMER_KEY,
    join_e7bf.NAME,
    join_e7bf.ADDRESS,
    join_e7bf.PHONE_NUMBER,
    join_e7bf.ACCOUNT_BALANCE,
    join_e7bf.MARKET_SEGMENT
  FROM join_e7bf
  JOIN stg_tpch_regions
    ON join_e7bf.REGION_KEY = stg_tpch_regions.REGION_KEY
), join_5b86 AS (
  SELECT
    join_6774.NATION,
    join_6774.REGION,
    join_6774.CUSTOMER_KEY,
    join_6774.NAME,
    join_6774.ADDRESS,
    join_6774.PHONE_NUMBER,
    join_6774.ACCOUNT_BALANCE,
    join_6774.MARKET_SEGMENT,
    customer_tier.LIFETIME_VALUE,
    customer_tier.TIER_NAME
  FROM join_6774
  LEFT JOIN customer_tier
    ON join_6774.CUSTOMER_KEY = customer_tier.CUSTOMER_KEY
), order_7ab6 AS (
  SELECT
    *
  FROM join_5b86
  ORDER BY
    CUSTOMER_KEY ASC
), dim_customers_v1 AS (
  SELECT
    *
  FROM order_7ab6
)
SELECT
  *
FROM dim_customers_v1