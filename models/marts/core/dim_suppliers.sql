WITH stg_tpch_suppliers AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_suppliers') }}
), stg_tpch_nations AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_nations') }}
), stg_tpch_regions AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_regions') }}
), join_17a7 AS (
  SELECT
    stg_tpch_nations.NAME AS NATION,
    stg_tpch_suppliers.SUPPLIER_KEY,
    stg_tpch_suppliers.SUPPLIER_NAME,
    stg_tpch_suppliers.SUPPLIER_ADDRESS,
    stg_tpch_suppliers.PHONE_NUMBER,
    stg_tpch_suppliers.ACCOUNT_BALANCE,
    stg_tpch_nations.REGION_KEY
  FROM stg_tpch_suppliers
  JOIN stg_tpch_nations
    ON stg_tpch_suppliers.NATION_KEY = stg_tpch_nations.NATION_KEY
), join_9977 AS (
  SELECT
    join_17a7.NATION,
    stg_tpch_regions.NAME AS REGION,
    join_17a7.SUPPLIER_KEY,
    join_17a7.SUPPLIER_NAME,
    join_17a7.SUPPLIER_ADDRESS,
    join_17a7.PHONE_NUMBER,
    join_17a7.ACCOUNT_BALANCE
  FROM join_17a7
  JOIN stg_tpch_regions
    ON join_17a7.REGION_KEY = stg_tpch_regions.REGION_KEY
), dim_suppliers AS (
  SELECT
    *
  FROM join_9977
)
SELECT
  *
FROM dim_suppliers