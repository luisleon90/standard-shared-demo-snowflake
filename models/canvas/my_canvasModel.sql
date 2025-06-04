WITH fct_orders AS (
  /* orders fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT
), my_canvasmodel_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM my_canvasmodel_sql