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
), rename_1 AS (
  SELECT
    ORDER_MONTH,
    GROSS_REVENUE
  FROM aggregate_1
), formula_2 AS (
  SELECT
    *,
    LAG(GROSS_REVENUE) OVER (ORDER BY ORDER_MONTH) AS PREVIOUS_MONTH_REVENUE
  FROM rename_1
), rename_2 AS (
  SELECT
    ORDER_MONTH,
    GROSS_REVENUE,
    PREVIOUS_MONTH_REVENUE
  FROM formula_2
), formula_3 AS (
  SELECT
    *,
    (
      GROSS_REVENUE - PREVIOUS_MONTH_REVENUE
    ) / PREVIOUS_MONTH_REVENUE AS REVENUE_GROWTH_MOM
  FROM rename_2
), order_1 AS (
  SELECT
    *
  FROM formula_3
  ORDER BY
    ORDER_MONTH ASC
), untitled_sql AS (
  SELECT
    ORDER_MONTH,
    GROSS_REVENUE,
    PREVIOUS_MONTH_REVENUE,
    REVENUE_GROWTH_MOM
  FROM order_1
)
SELECT
  *
FROM untitled_sql