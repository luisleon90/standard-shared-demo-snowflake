WITH input AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), filter_1 AS (
  SELECT
    *
  FROM input
  WHERE
    ORDER_DATE >= '2024-12-31'
), aggregation AS (
  SELECT
    CUSTOMER_KEY,
    AVG(NET_ITEM_SALES_AMOUNT) AS avg_NET_ITEM_SALES_AMOUNT
  FROM filter_1
  GROUP BY
    CUSTOMER_KEY
), "order" AS (
  SELECT
    *
  FROM aggregation
  ORDER BY
    avg_NET_ITEM_SALES_AMOUNT DESC
), sales2025_sql AS (
  SELECT
    *
  FROM "order"
)
SELECT
  *
FROM sales2025_sql