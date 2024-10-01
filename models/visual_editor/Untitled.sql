WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY AS CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT AS "Customer Lifetime Value"
  FROM fct_orders
  GROUP BY
    1,
    2
)
SELECT
  *
FROM aggregate_1