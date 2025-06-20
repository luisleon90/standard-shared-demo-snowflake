WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), formula_1 AS (
  SELECT
    *,
    ACCOUNT_BALANCE < 0 AS HAS_NEGATIVE_BALANCE
  FROM dim_customers
), untitled_2_sql AS (
  SELECT
    *
  FROM formula_1
)
SELECT
  *
FROM untitled_2_sql