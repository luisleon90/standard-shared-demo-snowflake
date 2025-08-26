WITH input AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), filter AS (
  SELECT
    *
  FROM input
  WHERE
    ORDER_DATE >= '2024-12-31'
), aggregation AS (
  SELECT
    CUSTOMER_KEY,
    AVG(NET_ITEM_SALES_AMOUNT) AS avg_NET_ITEM_SALES_AMOUNT
  FROM filter
  GROUP BY
    CUSTOMER_KEY
), sales2025_sql AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM sales2025_sql