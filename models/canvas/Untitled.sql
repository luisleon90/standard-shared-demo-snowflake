WITH input AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    COUNT(DISTINCT ORDER_KEY) AS countd_ORDER_KEY
  FROM input
  GROUP BY
    CUSTOMER_KEY
), untitled_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM untitled_sql