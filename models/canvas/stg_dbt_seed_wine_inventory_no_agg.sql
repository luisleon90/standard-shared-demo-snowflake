WITH dbt_seed_wine_inventory_no_agg_csv AS (
  SELECT
    *
  FROM {{ source('uploads', 'dbt_seed_wine_inventory_no_agg_csv') }}
), formula_1 AS (
  SELECT
    *,
    CASE WHEN VINTAGE_YEAR < 2000 THEN 'Before 2000' ELSE '2000 and After' END AS VINTAGE_GROUPING
  FROM dbt_seed_wine_inventory_no_agg_csv
), stg_dbt_seed_wine_inventory_no_agg_sql AS (
  SELECT
    *
  FROM formula_1
)
SELECT
  *
FROM stg_dbt_seed_wine_inventory_no_agg_sql