WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    STATUS_CODE,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY AS CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS CLV
  FROM fct_orders
  GROUP BY
    1
)
SELECT
  *
FROM aggregate_1