WITH input AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregation AS (
  SELECT
    ORDER_DATE,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT
  FROM input
  GROUP BY
    ORDER_DATE
), untitled_sql AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM untitled_sql