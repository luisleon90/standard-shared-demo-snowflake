WITH input_model_1 AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), input_model_2 AS (
  SELECT
    *
  FROM {{ ref('order_items') }}
), join_1 AS (
  SELECT
    *
  FROM input_model_1
  LEFT JOIN input_model_2
    ON input_model_1.ORDER_KEY = input_model_2.ORDER_KEY
), untitled_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM untitled_sql