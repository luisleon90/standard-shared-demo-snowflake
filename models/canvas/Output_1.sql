WITH fct_order_items AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_order_items') }}
), dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), "join" AS (
  SELECT
    *
  FROM fct_order_items
  JOIN dim_customers
    ON fct_order_items.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS NET_SALES
  FROM "join"
  GROUP BY
    CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    NET_SALES DESC
  LIMIT 10
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1