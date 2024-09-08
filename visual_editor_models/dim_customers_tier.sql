WITH stg_tpch_nations AS (
  SELECT
    NATION_KEY,
    NAME,
    REGION_KEY,
    COMMENT
  FROM {{ ref('stg_tpch_nations') }}
), stg_tpch_customers AS (
  SELECT
    CUSTOMER_KEY,
    NAME,
    ADDRESS,
    NATION_KEY,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    COMMENT
  FROM {{ ref('stg_tpch_customers') }}
), join_1 AS (
  SELECT
    stg_tpch_customers.CUSTOMER_KEY,
    stg_tpch_customers.NAME,
    stg_tpch_customers.ADDRESS,
    stg_tpch_customers.NATION_KEY,
    stg_tpch_customers.PHONE_NUMBER,
    stg_tpch_customers.ACCOUNT_BALANCE,
    stg_tpch_customers.MARKET_SEGMENT,
    stg_tpch_customers.COMMENT,
    stg_tpch_nations.NATION_KEY AS NATION_KEY_1,
    stg_tpch_nations.NAME AS NAME_1,
    stg_tpch_nations.REGION_KEY,
    stg_tpch_nations.COMMENT AS COMMENT_1
  FROM stg_tpch_customers
  JOIN stg_tpch_nations
    ON stg_tpch_customers.CUSTOMER_KEY = stg_tpch_nations.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    account_balance,
    market_segment,
    comment,
    nation_key,
    name,
    phone_number,
    address,
    region_key,
    customer_key,
    CASE
      WHEN NATION_KEY IN (1, 2, 3)
      THEN 'English'
      WHEN NATION_KEY IN (4, 5, 6)
      THEN 'Spanish'
      WHEN NATION_KEY IN (7, 8, 9)
      THEN 'French'
      ELSE 'Other'
    END AS Language
  FROM join_1
)
SELECT
  *
FROM formula_1