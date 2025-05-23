WITH raw_orders AS (
  SELECT
    ORDER_ID,
    CUSTOMER_ID,
    STATUS,
    ORDER_DATE,
    MODIFIED_AT
  FROM {{ ref('raw_orders') }}
  LIMIT 10
), formula_1 AS (
  SELECT
    *,
    CASE WHEN STATUS = 'completed' THEN 1 ELSE NULL END AS COMPLETED_ORDERS,
    CASE WHEN STATUS = 'cancelled' THEN 1 ELSE NULL END AS CANCELLED_ORDERS
  FROM raw_orders
), aggregate_1 AS (
  SELECT
    CUSTOMER_ID,
    COUNT(ORDER_ID) AS TOTAL_ORDERS,
    COUNT(COMPLETED_ORDERS) AS COMPLETED_ORDERS,
    COUNT(CANCELLED_ORDERS) AS CANCELLED_ORDERS
  FROM formula_1
  GROUP BY
    CUSTOMER_ID
), join_1 AS (
  SELECT
    raw_orders.ORDER_ID AS ORDER_IDENTIFIER,
    raw_orders.CUSTOMER_ID AS CLIENT_ID,
    raw_orders.STATUS AS ORDER_STATUS,
    raw_orders.ORDER_DATE AS ORDER_PLACED_DATE,
    raw_orders.MODIFIED_AT AS LAST_MODIFIED_DATE,
    aggregate_1.TOTAL_ORDERS,
    aggregate_1.COMPLETED_ORDERS,
    aggregate_1.CANCELLED_ORDERS
  FROM raw_orders
  LEFT JOIN aggregate_1
    ON raw_orders.CUSTOMER_ID = aggregate_1.CUSTOMER_ID
), untitled_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM untitled_sql