WITH fct_orders AS (
  /* orders fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), untitled_sql AS (
  SELECT
    *
  FROM fct_orders
)
SELECT
  *
FROM untitled_sql