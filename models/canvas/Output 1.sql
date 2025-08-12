WITH agg_daily_returned_orders AS (
  SELECT
    *
  FROM {{ ref('agg_daily_returned_orders') }}
), output_1 AS (
  SELECT
    *
  FROM agg_daily_returned_orders
)
SELECT
  *
FROM output_1