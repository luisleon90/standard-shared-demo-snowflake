WITH monthly_gross_revenue AS (
  SELECT
    ORDER_MONTH,
    GROSS_REVENUE
  FROM {{ ref('monthly_gross_revenue') }}
), formula_1 AS (
  SELECT
    ORDER_MONTH,
    GROSS_REVENUE,
    LAG(GROSS_REVENUE) OVER (ORDER BY ORDER_MONTH) AS PREVIOUS_MONTH_REVENUE,
    (
      GROSS_REVENUE - LAG(GROSS_REVENUE) OVER (ORDER BY ORDER_MONTH)
    ) / LAG(GROSS_REVENUE) OVER (ORDER BY ORDER_MONTH) AS REVENUE_GROWTH_RATE
  FROM monthly_gross_revenue
), order_1 AS (
  SELECT
    *
  FROM formula_1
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