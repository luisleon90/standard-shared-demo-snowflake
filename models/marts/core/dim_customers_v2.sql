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
), customer_flags AS (
  SELECT
    *
  FROM {{ ref('customer_flags') }}
), join_7d4f AS (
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
), join_57c0 AS (
  SELECT
    join_7d4f.NATION,
    stg_tpch_regions.NAME AS REGION,
    join_7d4f.CUSTOMER_KEY,
    join_7d4f.NAME,
    join_7d4f.ADDRESS,
    join_7d4f.PHONE_NUMBER,
    join_7d4f.ACCOUNT_BALANCE,
    join_7d4f.MARKET_SEGMENT
  FROM join_7d4f
  JOIN stg_tpch_regions
    ON join_7d4f.REGION_KEY = stg_tpch_regions.REGION_KEY
), join_3250 AS (
  SELECT
    join_57c0.NATION,
    join_57c0.REGION,
    join_57c0.CUSTOMER_KEY,
    join_57c0.NAME,
    join_57c0.ADDRESS,
    join_57c0.PHONE_NUMBER,
    join_57c0.ACCOUNT_BALANCE,
    join_57c0.MARKET_SEGMENT,
    customer_flags.LIFETIME_VALUE,
    customer_flags.IS_HIGH_VALUE,
    customer_flags.IS_MID_VALUE,
    customer_flags.IS_LOW_VALUE
  FROM join_57c0
  LEFT JOIN customer_flags
    ON join_57c0.CUSTOMER_KEY = customer_flags.CUSTOMER_KEY
), order_53f6 AS (
  SELECT
    *
  FROM join_3250
  ORDER BY
    CUSTOMER_KEY ASC
), dim_customers_v2 AS (
  SELECT
    *
  FROM order_53f6
)
SELECT
  *
FROM dim_customers_v2