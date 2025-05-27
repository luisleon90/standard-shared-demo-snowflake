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
    customer_flags.LIFETIME_VALUE,
    customer_flags.IS_HIGH_VALUE,
    customer_flags.IS_MID_VALUE,
    customer_flags.IS_LOW_VALUE
  FROM join_2
  LEFT JOIN customer_flags
    ON join_2.CUSTOMER_KEY = customer_flags.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    NATION,
    REGION,
    CUSTOMER_KEY,
    NAME,
    ADDRESS,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    LIFETIME_VALUE,
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE,
    CASE WHEN ACCOUNT_BALANCE < 0 THEN TRUE ELSE FALSE END AS HAS_NEGATIVE_BALANCE
  FROM join_3
), order_1 AS (
  SELECT
    *
  FROM formula_1
  ORDER BY
    CUSTOMER_KEY ASC
), dim_customers_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM dim_customers_sql