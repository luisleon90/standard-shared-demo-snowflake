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
), rename_1 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS CUSTOMER_CUSTOMER_KEY, NAME AS CUSTOMER_NAME, NATION_KEY AS CUSTOMER_NATION_KEY, COMMENT AS CUSTOMER_COMMENT)
  FROM stg_tpch_customers
), rename_2 AS (
  SELECT
    *
    RENAME (NAME AS NATION_NAME, NATION_KEY AS NATION_NATION_KEY, COMMENT AS NATION_COMMENT, REGION_KEY AS NATION_REGION_KEY)
  FROM stg_tpch_nations
), rename_3 AS (
  SELECT
    *
    RENAME (NAME AS REGION_NAME, COMMENT AS REGION_COMMENT, REGION_KEY AS REGION_REGION_KEY)
  FROM stg_tpch_regions
), rename_4 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS CUSTOMER_FLAGS_CUSTOMER_KEY)
  FROM customer_flags
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON rename_1.CUSTOMER_NATION_KEY = rename_2.NATION_NATION_KEY
), join_2 AS (
  SELECT
    join_1.CUSTOMER_CUSTOMER_KEY,
    join_1.CUSTOMER_NAME,
    join_1.ADDRESS,
    join_1.CUSTOMER_NATION_KEY,
    join_1.PHONE_NUMBER,
    join_1.ACCOUNT_BALANCE,
    join_1.MARKET_SEGMENT,
    join_1.CUSTOMER_COMMENT,
    join_1.NATION_NATION_KEY,
    join_1.NATION_REGION_KEY,
    join_1.NATION_COMMENT,
    rename_3.REGION_REGION_KEY,
    rename_3.REGION_NAME,
    rename_3.REGION_COMMENT
  FROM join_1
  JOIN rename_3
    ON join_1.NATION_REGION_KEY = rename_3.REGION_REGION_KEY
), join_3 AS (
  SELECT
    *
  FROM join_2
  LEFT JOIN rename_4
    ON join_2.CUSTOMER_CUSTOMER_KEY = rename_4.CUSTOMER_FLAGS_CUSTOMER_KEY
), rename_5 AS (
  SELECT
    CUSTOMER_CUSTOMER_KEY AS CUSTOMER_KEY,
    CUSTOMER_NAME AS NAME,
    ADDRESS,
    NATION_NAME AS NATION,
    REGION_NAME AS REGION,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    LIFETIME_VALUE,
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
  FROM join_3
), order_1 AS (
  SELECT
    *
  FROM rename_5
  ORDER BY
    CUSTOMER_KEY ASC
), dim_customers_v2 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM dim_customers_v2