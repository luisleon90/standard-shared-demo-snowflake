WITH input AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregation AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT,
    COUNT(DISTINCT ORDER_KEY) AS countd_ORDER_KEY
  FROM input
  GROUP BY
    CUSTOMER_KEY
), projection AS (
  SELECT
    *
  FROM aggregation
), lifetime_analys_sql AS (
  SELECT
    *
  FROM projection
)
SELECT
  *
FROM lifetime_analys_sql