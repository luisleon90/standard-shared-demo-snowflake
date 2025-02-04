WITH stg_tpch_nations AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_nations') }}
), stg_tpch_regions AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_regions') }}
), join_1 AS (
  SELECT
    stg_tpch_nations.NATION_KEY AS nation_id,
    stg_tpch_nations.NAME AS country,
    stg_tpch_regions.NAME AS region
  FROM stg_tpch_nations
  JOIN stg_tpch_regions
    ON stg_tpch_nations.REGION_KEY = stg_tpch_regions.REGION_KEY
), roche_demo_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM roche_demo_sql