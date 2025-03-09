WITH input_model_1 AS (
  SELECT
    *
  FROM {{ ref('agg_returned_orders_by_month') }}
), filter_1 AS (
  SELECT
    *
  FROM input_model_1
  WHERE
    ORDER_MONTH < '2025-04-01'
), new_model_example_sql AS (
  SELECT
    *
  FROM filter_1
)
SELECT
  *
FROM new_model_example_sql