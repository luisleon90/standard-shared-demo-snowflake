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
), join_1 AS (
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
), join_2 AS (
  SELECT
    stg_tpch_regions.NAME AS REGION,
    join_1.NATION,
    join_1.CUSTOMER_KEY,
    join_1.NAME,
    join_1.ADDRESS,
    join_1.PHONE_NUMBER,
    join_1.ACCOUNT_BALANCE,
    join_1.MARKET_SEGMENT
  FROM join_1
  JOIN stg_tpch_regions
    ON join_1.REGION_KEY = stg_tpch_regions.REGION_KEY
), join_3 AS (
  SELECT
    join_2.NATION,
    join_2.REGION,
    join_2.CUSTOMER_KEY,
    join_2.NAME,
    join_2.ADDRESS,
    join_2.PHONE_NUMBER,
    join_2.ACCOUNT_BALANCE,
    join_2.MARKET_SEGMENT,
    customer_tier.LIFETIME_VALUE,
    customer_tier.TIER_NAME
  FROM join_2
  LEFT JOIN customer_tier
    ON join_2.CUSTOMER_KEY = customer_tier.CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_3
  ORDER BY
    CUSTOMER_KEY ASC
), aggregate_1 AS (
  SELECT
    MARKET_SEGMENT,
    COUNT(CUSTOMER_KEY) AS CUSTOMER_COUNT,
    SUM(ACCOUNT_BALANCE) AS TOTAL_ACCOUNT_BALANCE
  FROM order_1
  GROUP BY
    MARKET_SEGMENT
), dim_customers_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM dim_customers_sql