WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), filter_1 AS (
  SELECT
    *
  FROM fct_orders
  WHERE
    ORDER_DATE >= DATE_TRUNC('MONTH', CURRENT_DATE)
    AND ORDER_DATE < DATE_TRUNC('MONTH', DATEADD(MONTH, 1, CURRENT_DATE))
), aggregation AS (
  SELECT
    SUM(ORDER_COUNT) AS sum_ORDER_COUNT
  FROM filter_1
  LIMIT 25
), output_1 AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM output_1