WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), filter_1 AS (
  SELECT
    *
  FROM fct_orders
  WHERE
    ORDER_DATE > '2024-12-31'
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    AVG(NET_ITEM_SALES_AMOUNT) AS AVG_SALES_AMOUNT
  FROM filter_1
  GROUP BY
    CUSTOMER_KEY
), orders2025_sql AS (
  SELECT
    CUSTOMER_KEY,
    AVG_SALES_AMOUNT
  FROM aggregate_1
)
SELECT
  *
FROM orders2025_sql