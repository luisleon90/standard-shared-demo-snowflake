WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers', v=2) }}
), formula_1 AS (
  SELECT
    CUSTOMER_KEY,
    LIFETIME_VALUE AS TOTAL_LIFETIME_VALUE,
    CASE
      WHEN SUM(LIFETIME_VALUE) > 3500000
      THEN 'gold'
      WHEN SUM(LIFETIME_VALUE) BETWEEN 2000000 AND 3500000
      THEN 'silver'
      ELSE 'bronze'
    END AS TIER
  FROM dim_customers
), aggregation_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(LIFETIME_VALUE) AS TOTAL_LIFETIME_VALUE
  FROM formula_1
  GROUP BY
    CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM aggregation_1
  ORDER BY
    CUSTOMER_KEY ASC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated