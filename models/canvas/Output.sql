WITH input AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregation AS (
  SELECT
    CUSTOMER_KEY,
    COUNT(ORDER_KEY) AS count_ORDER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT
  FROM input
  GROUP BY
    CUSTOMER_KEY
), output AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM output