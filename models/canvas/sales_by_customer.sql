WITH fct_order_items AS (
  /* order items fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_order_items') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS sum_GROSS_ITEM_SALES_AMOUNT
  FROM fct_order_items
  GROUP BY
    CUSTOMER_KEY
), sales_by_customer_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM sales_by_customer_sql