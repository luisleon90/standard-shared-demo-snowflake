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
), join_f81e AS (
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
), join_7154 AS (
  SELECT
    join_f81e.NATION,
    stg_tpch_regions.NAME AS REGION,
    join_f81e.CUSTOMER_KEY,
    join_f81e.NAME,
    join_f81e.ADDRESS,
    join_f81e.PHONE_NUMBER,
    join_f81e.ACCOUNT_BALANCE,
    join_f81e.MARKET_SEGMENT
  FROM join_f81e
  JOIN stg_tpch_regions
    ON join_f81e.REGION_KEY = stg_tpch_regions.REGION_KEY
), join_2d76 AS (
  SELECT
    join_7154.NATION,
    join_7154.REGION,
    join_7154.CUSTOMER_KEY,
    join_7154.NAME,
    join_7154.ADDRESS,
    join_7154.PHONE_NUMBER,
    join_7154.ACCOUNT_BALANCE,
    join_7154.MARKET_SEGMENT,
    customer_flags.LIFETIME_VALUE,
    customer_flags.IS_HIGH_VALUE,
    customer_flags.IS_MID_VALUE,
    customer_flags.IS_LOW_VALUE
  FROM join_7154
  LEFT JOIN customer_flags
    ON join_7154.CUSTOMER_KEY = customer_flags.CUSTOMER_KEY
), order_9492 AS (
  SELECT
    *
  FROM join_2d76
  ORDER BY
    CUSTOMER_KEY ASC
), dim_customers_v2 AS (
  SELECT
    *
  FROM order_9492
)
SELECT
  *
FROM dim_customers_v2