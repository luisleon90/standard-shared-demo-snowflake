WITH input_model_1 AS (
  SELECT
    *
  FROM {{ ref('order_items') }}
), input_model_2 AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_orders') }}
), formula_1 AS (
  SELECT
    *,
    MAX(CASE WHEN IS_RETURN = 'Y' THEN 1 ELSE 0 END) OVER (PARTITION BY ORDER_KEY) AS HAS_RETURNED_ITEMS
  FROM input_model_1
), aggregation_1 AS (
  SELECT
    ORDER_KEY,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS sum_GROSS_ITEM_SALES_AMOUNT
  FROM formula_1
  GROUP BY
    ORDER_KEY
), join_1 AS (
  SELECT
    *
  FROM aggregation_1
  JOIN input_model_2
    ON aggregation_1.ORDER_KEY = input_model_2.ORDER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    ORDER_DATE ASC
), my_invesco_demo_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM my_invesco_demo_sql