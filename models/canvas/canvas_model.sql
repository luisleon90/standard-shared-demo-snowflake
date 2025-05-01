WITH stg_tpch_customers AS (
  /* staging layer for customers data */
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_customers') }}
), stg_tpch_nations AS (
  /* staging layer for nations data */
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_nations') }}
), join_1 AS (
  SELECT
    *
  FROM stg_tpch_customers
  JOIN stg_tpch_nations
    ON stg_tpch_customers.NATION_KEY = stg_tpch_nations.NATION_KEY
), canvas_model_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM canvas_model_sql