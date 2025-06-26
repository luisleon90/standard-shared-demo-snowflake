WITH fct_orders AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), order_1 AS (
  SELECT
    *
  FROM fct_orders
  ORDER BY
    NET_ITEM_SALES_AMOUNT DESC
  LIMIT 5
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1