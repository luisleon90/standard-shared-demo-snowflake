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
), join_1be0 AS (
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
), join_8e47 AS (
  SELECT
    join_1be0.NATION,
    stg_tpch_regions.NAME AS REGION,
    join_1be0.CUSTOMER_KEY,
    join_1be0.NAME,
    join_1be0.ADDRESS,
    join_1be0.PHONE_NUMBER,
    join_1be0.ACCOUNT_BALANCE,
    join_1be0.MARKET_SEGMENT
  FROM join_1be0
  JOIN stg_tpch_regions
    ON join_1be0.REGION_KEY = stg_tpch_regions.REGION_KEY
), join_6c9b AS (
  SELECT
    join_8e47.NATION,
    join_8e47.REGION,
    join_8e47.CUSTOMER_KEY,
    join_8e47.NAME,
    join_8e47.ADDRESS,
    join_8e47.PHONE_NUMBER,
    join_8e47.ACCOUNT_BALANCE,
    join_8e47.MARKET_SEGMENT,
    customer_flags.LIFETIME_VALUE,
    customer_flags.IS_HIGH_VALUE,
    customer_flags.IS_MID_VALUE,
    customer_flags.IS_LOW_VALUE
  FROM join_8e47
  LEFT JOIN customer_flags
    ON join_8e47.CUSTOMER_KEY = customer_flags.CUSTOMER_KEY
), order_0401 AS (
  SELECT
    *
  FROM join_6c9b
  ORDER BY
    CUSTOMER_KEY ASC
), dim_customers_v2 AS (
  SELECT
    *
  FROM order_0401
)
SELECT
  *
FROM dim_customers_v2