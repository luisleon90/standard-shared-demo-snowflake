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
), customer_nation_join AS (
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
    customer_nation_join.NATION,
    customer_nation_join.CUSTOMER_KEY,
    customer_nation_join.NAME,
    customer_nation_join.ADDRESS,
    customer_nation_join.PHONE_NUMBER,
    customer_nation_join.ACCOUNT_BALANCE,
    customer_nation_join.MARKET_SEGMENT
  FROM customer_nation_join
  JOIN stg_tpch_regions
    ON customer_nation_join.REGION_KEY = stg_tpch_regions.REGION_KEY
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
), order_1 AS (
  SELECT
    *
  FROM join_3
  ORDER BY
    CUSTOMER_KEY ASC
), formula_1 AS (
  SELECT
    *,
    COALESCE(IS_HIGH_VALUE, 0) AS HIGH_VALUE_0
  FROM order_1
), formula_2 AS (
  SELECT
    *,
    COALESCE(IS_MID_VALUE, 0) AS MID_VALUE_0
  FROM formula_1
), aggregation AS (
  SELECT
    NATION,
    MAX(IS_HIGH_VALUE) AS max_IS_HIGH_VALUE
  FROM formula_2
  GROUP BY
    NATION
), generated AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM generated