WITH fct_order_items AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers', v=2) }}
), rename_1 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS FCT_ORDER_ITEMS_CUSTOMER_KEY)
  FROM fct_order_items
), rename_2 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS DIM_CUSTOMERS_CUSTOMER_KEY)
  FROM dim_customers
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON FCT_ORDER_ITEMS.CUSTOMER_KEY = DIM_CUSTOMERS.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    REGION,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_SALES
  FROM join_1
  GROUP BY
    REGION
), rename_3 AS (
  SELECT
    REGION,
    TOTAL_SALES
  FROM aggregate_1
), order_1 AS (
  SELECT
    *
  FROM rename_3
  ORDER BY
    TOTAL_SALES DESC
), output_1 AS (
  SELECT
    REGION,
    TOTAL_SALES
  FROM order_1
)
SELECT
  *
FROM output_1