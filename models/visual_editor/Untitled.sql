WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers', v=2) }}
), formula_1 AS (
  SELECT
    *,
    CASE
      WHEN age BETWEEN 18 AND 25
      THEN '18-25'
      WHEN age BETWEEN 26 AND 35
      THEN '26-35'
      WHEN age BETWEEN 36 AND 45
      THEN '36-45'
      WHEN age > 45
      THEN '46+'
      ELSE 'Unknown'
    END AS age_group
  FROM dim_customers
)
SELECT
  *
FROM formula_1