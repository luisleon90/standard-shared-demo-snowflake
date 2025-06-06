WITH fct_order_items AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_order_items') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_NET_SALES
  FROM fct_order_items
  GROUP BY
    CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_NET_SALES DESC
  LIMIT 10
), top_customers AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM top_customers