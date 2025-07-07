WITH fct_order_items AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), formula_1 AS (
  SELECT
    *,
    DATE_TRUNC('MONTH', ORDER_DATE) AS ORDER_MONTH
  FROM fct_order_items
), aggregate_1 AS (
  SELECT
    ORDER_MONTH,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS GROSS_REVENUE
  FROM formula_1
  GROUP BY
    ORDER_MONTH
), formula_2 AS (
  SELECT
    ORDER_MONTH,
    GROSS_REVENUE,
    LAG(GROSS_REVENUE) OVER (ORDER BY ORDER_MONTH) AS PREVIOUS_MONTH_REVENUE,
    (
      GROSS_REVENUE - LAG(GROSS_REVENUE) OVER (ORDER BY ORDER_MONTH)
    ) / NULLIF(LAG(GROSS_REVENUE) OVER (ORDER BY ORDER_MONTH), 0) AS REVENUE_GROWTH_RATE
  FROM aggregate_1
), order_1 AS (
  SELECT
    *
  FROM formula_2
  ORDER BY
    ORDER_MONTH ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql