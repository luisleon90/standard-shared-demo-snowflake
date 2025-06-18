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
  LIMIT 100
), test_table_sql AS (
  SELECT
    *
  FROM filter_1
)
SELECT
  *
FROM test_table_sql