WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), formula_1 AS (
  SELECT
    ORDER_DATE,
    SUM(NET_ITEM_SALES_AMOUNT) OVER (ORDER BY ORDER_DATE range BETWEEN UNBOUNDED preceding AND CURRENT ROW) AS CUMULATIVE_NET_SALES
  FROM fct_orders
), formula_2 AS (
  SELECT
    *,
    DATE_TRUNC('YEAR', ORDER_DATE) AS ORDER_YEAR
  FROM formula_1
), aggregate_1 AS (
  SELECT
    ORDER_YEAR,
    MAX(CUMULATIVE_NET_SALES) AS CUMULATIVE_YEARLY_NET_SALES
  FROM formula_2
  GROUP BY
    ORDER_YEAR
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    ORDER_YEAR ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql