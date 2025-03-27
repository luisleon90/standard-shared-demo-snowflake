WITH input_1 AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    CUSTOMER_KEY,
    STATUS_CODE,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('analytics', 'fct_orders') }}
), input_2 AS (
  SELECT
    CUSTOMER_KEY,
    REGION
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), join_1 AS (
  SELECT
    *
  FROM input_1
  JOIN input_2
    ON input_1.CUSTOMER_KEY = input_2.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    REGION,
    COUNT(ORDER_KEY) AS count_ORDER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT
  FROM join_1
  GROUP BY
    REGION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    sum_NET_ITEM_SALES_AMOUNT DESC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql