WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), c AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), filter_1 AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT
  FROM fct_orders
  WHERE
    ORDER_DATE >= DATEADD(QUARTER, -1, CURRENT_DATE)
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_SALES
  FROM filter_1
  GROUP BY
    CUSTOMER_KEY
), join_1 AS (
  SELECT
    c.CUSTOMER_KEY,
    c.NAME,
    c.ACCOUNT_BALANCE,
    aggregate_1.TOTAL_SALES
  FROM c
  JOIN aggregate_1
    ON c.CUSTOMER_KEY = aggregate_1.CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    TOTAL_SALES DESC
  LIMIT 10
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1