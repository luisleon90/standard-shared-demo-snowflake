WITH fct_order_items AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), filter_1 AS (
  SELECT
    *
  FROM fct_order_items
  WHERE
    DATE_TRUNC('MONTH', ORDER_DATE) = DATE_TRUNC('MONTH', CURRENT_DATE)
), order_1 AS (
  SELECT
    *
  FROM filter_1
  ORDER BY
    ORDER_DATE DESC
  LIMIT 100
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1