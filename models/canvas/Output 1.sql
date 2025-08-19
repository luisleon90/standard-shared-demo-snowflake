WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), filter_1 AS (
  SELECT
    GROSS_ITEM_SALES_AMOUNT
  FROM fct_orders
  WHERE
    ORDER_DATE >= DATEADD(MONTH, -1, CURRENT_DATE) AND ORDER_DATE < CURRENT_DATE
), aggregate_1 AS (
  SELECT
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_ORDER_VALUE
  FROM filter_1
), output_1 AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM output_1