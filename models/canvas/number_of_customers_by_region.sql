WITH stg_tpch_customers AS (
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_customers') }}
), stg_tpch_nations AS (
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_nations') }}
), stg_tpch_regions AS (
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_regions') }}
), rename_1 AS (
  SELECT
    *
    RENAME (NAME AS STG_TPCH_CUSTOMERS_NAME, COMMENT AS STG_TPCH_CUSTOMERS_COMMENT)
  FROM stg_tpch_customers
), rename_2 AS (
  SELECT
    *
    RENAME (NAME AS STG_TPCH_NATIONS_NAME, COMMENT AS STG_TPCH_NATIONS_COMMENT)
  FROM stg_tpch_nations
), rename_3 AS (
  SELECT
    *
    RENAME (NAME AS STG_TPCH_REGIONS_NAME, COMMENT AS STG_TPCH_REGIONS_COMMENT, REGION_KEY AS STG_TPCH_REGIONS_REGION_KEY)
  FROM stg_tpch_regions
), join_1 AS (
  SELECT
    *
  FROM rename_1
  LEFT JOIN rename_2
    USING (NATION_KEY)
), rename_4 AS (
  SELECT
    CUSTOMER_KEY,
    STG_TPCH_CUSTOMERS_NAME AS JOIN_1_NAME,
    ADDRESS,
    NATION_KEY,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    STG_TPCH_CUSTOMERS_COMMENT AS JOIN_1_COMMENT,
    REGION_KEY AS JOIN_1_REGION_KEY
  FROM join_1
), join_2 AS (
  SELECT
    *
  FROM rename_4
  LEFT JOIN rename_3
    ON rename_4.JOIN_1_REGION_KEY = rename_3.STG_TPCH_REGIONS_REGION_KEY
), rename_5 AS (
  SELECT
    CUSTOMER_KEY,
    JOIN_1_NAME AS NAME,
    ADDRESS,
    NATION_KEY,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    JOIN_1_COMMENT AS COMMENT,
    JOIN_1_REGION_KEY AS REGION_KEY,
    STG_TPCH_REGIONS_NAME AS REGION_NAME
  FROM join_2
), aggregate_1 AS (
  SELECT
    REGION_NAME,
    COUNT(DISTINCT CUSTOMER_KEY) AS COUNTD_CUSTOMER_KEY
  FROM rename_5
  GROUP BY
    REGION_NAME
), number_of_customers_by_region_sql AS (
  SELECT
    REGION_NAME,
    COUNTD_CUSTOMER_KEY
  FROM aggregate_1
)
SELECT
  *
FROM number_of_customers_by_region_sql