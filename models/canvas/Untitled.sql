WITH stg_tpch_customers AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_customers') }}
), stg_tpch_regions AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_regions') }}
), stg_tpch_nations AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_nations') }}
), rename_1 AS (
  SELECT
    CUSTOMER_KEY,
    NATION_KEY AS C_NATION_KEY
  FROM stg_tpch_customers
), rename_2 AS (
  SELECT
    REGION_KEY AS R_REGION_KEY,
    NAME AS REGION_NAME
  FROM stg_tpch_regions
), rename_3 AS (
  SELECT
    NATION_KEY AS N_NATION_KEY,
    REGION_KEY AS N_REGION_KEY
  FROM stg_tpch_nations
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_3
    ON rename_1.C_NATION_KEY = rename_3.N_NATION_KEY
), join_2 AS (
  SELECT
    *
  FROM join_1
  JOIN rename_2
    ON join_1.N_REGION_KEY = rename_2.R_REGION_KEY
), aggregate_1 AS (
  SELECT
    REGION_NAME,
    COUNT(CUSTOMER_KEY) AS NUMBER_OF_CUSTOMERS
  FROM join_2
  GROUP BY
    REGION_NAME
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    REGION_NAME ASC
), untitled_sql AS (
  SELECT
    REGION_NAME,
    NUMBER_OF_CUSTOMERS
  FROM order_1
)
SELECT
  *
FROM untitled_sql