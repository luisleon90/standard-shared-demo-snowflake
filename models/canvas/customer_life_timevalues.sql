WITH input AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT,
    COUNT(ORDER_KEY) AS count_ORDER_KEY
  FROM input
  GROUP BY
    CUSTOMER_KEY
), "order" AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    sum_NET_ITEM_SALES_AMOUNT ASC
), customer_life_timevalues_sql AS (
  SELECT
    *
  FROM "order"
)
SELECT
  *
FROM customer_life_timevalues_sql