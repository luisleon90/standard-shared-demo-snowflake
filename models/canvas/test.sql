WITH stg_tpch_customers AS (
  /* staging layer for customers data */
  SELECT
    *
  FROM {{ ref('analytics', 'stg_tpch_customers') }}
), filter AS (
  SELECT
    *
  FROM stg_tpch_customers
  WHERE
    MARKET_SEGMENT = 'BUILDING'
), test_sql AS (
  SELECT
    *
  FROM filter
)
SELECT
  *
FROM test_sql