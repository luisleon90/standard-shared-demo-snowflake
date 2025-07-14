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
    RENAME (CUSTOMER_KEY AS CUSTOMER_TIER_CUSTOMER_KEY)
  FROM customer_tier
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON rename_1.CUSTOMER_NATION_KEY = rename_2.NATION_NATION_KEY
), join_2 AS (
  SELECT
    *
  FROM join_1
  JOIN rename_3
    ON join_1.NATION_REGION_KEY = rename_3.REGION_REGION_KEY
), join_3 AS (
  SELECT
    *
  FROM join_2
  LEFT JOIN rename_4
    ON join_2.CUSTOMER_CUSTOMER_KEY = rename_4.CUSTOMER_TIER_CUSTOMER_KEY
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
    TIER_NAME
  FROM join_3
), order_1 AS (
  SELECT
    *
  FROM rename_5
  ORDER BY
    CUSTOMER_KEY ASC
), aggregate_1 AS (
  SELECT
    MARKET_SEGMENT,
    COUNT(*) AS CUSTOMER_COUNT,
    AVG(ACCOUNT_BALANCE) AS AVG_ACCOUNT_BALANCE
  FROM order_1
  GROUP BY
    MARKET_SEGMENT
), order_2 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    MARKET_SEGMENT ASC
), dim_customers_sql AS (
  SELECT
    MARKET_SEGMENT,
    CUSTOMER_COUNT,
    AVG_ACCOUNT_BALANCE
  FROM order_2
)
SELECT
  *
FROM dim_customers_sql