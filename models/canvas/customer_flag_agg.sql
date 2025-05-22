WITH customer_flags AS (
  SELECT
    *
  FROM {{ ref('analytics', 'customer_flags') }}
), aggregate_2 AS (
  SELECT
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE,
    COUNT(DISTINCT CUSTOMER_KEY) AS countd_CUSTOMER_KEY
  FROM customer_flags
  GROUP BY
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
), customer_flag_agg_sql AS (
  SELECT
    *
  FROM aggregate_2
)
SELECT
  *
FROM customer_flag_agg_sql