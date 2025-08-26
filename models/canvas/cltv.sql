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
), cltv AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM cltv