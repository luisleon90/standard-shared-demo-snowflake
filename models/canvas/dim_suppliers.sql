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
), fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), join_1 AS (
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
), join_2 AS (
  SELECT
    stg_tpch_regions.NAME AS REGION,
    join_1.NATION,
    join_1.SUPPLIER_KEY,
    join_1.SUPPLIER_NAME,
    join_1.SUPPLIER_ADDRESS,
    join_1.PHONE_NUMBER,
    join_1.ACCOUNT_BALANCE
  FROM join_1
  JOIN stg_tpch_regions
    ON join_1.REGION_KEY = stg_tpch_regions.REGION_KEY
), join_3 AS (
  SELECT
    *
  FROM join_2
  LEFT JOIN fct_orders
    ON join_2.SUPPLIER_KEY = fct_orders.ORDER_KEY
), dim_suppliers_sql AS (
  SELECT
    *
  FROM join_3
)
SELECT
  *
FROM dim_suppliers_sql