WITH dim_customers AS (
  SELECT
    CUSTOMER_KEY,
    LIFETIME_VALUE
  FROM {{ ref('dim_customers') }}
), formula_1 AS (
  SELECT
    CUSTOMER_KEY,
    CASE
      WHEN LIFETIME_VALUE > 3500000
      THEN 'gold'
      WHEN LIFETIME_VALUE BETWEEN 2000000 AND 3500000
      THEN 'silver'
      ELSE 'bronze'
    END AS TIER
  FROM dim_customers
), generated AS (
  SELECT
    *
  FROM formula_1
)
SELECT
  *
FROM generated