WITH fct_orders AS (
  /* orders fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS total_customer_order_amount
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), my_first_canvas_model_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM my_first_canvas_model_sql