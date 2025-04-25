WITH dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), aggregate_1 AS (
  SELECT
    REGION,
    SUM(LIFETIME_VALUE) AS sum_LIFETIME_VALUE
  FROM dim_customers
  GROUP BY
    REGION
), my_first_low_code_model_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM my_first_low_code_model_sql