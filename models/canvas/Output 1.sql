WITH fct_order_items AS (
  SELECT
    CUSTOMER_KEY,
    SHIP_MODE,
    ORDER_ITEM_COUNT
  FROM {{ ref('fct_order_items') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SHIP_MODE,
    SUM(ORDER_ITEM_COUNT) AS TOTAL_ORDERED_ITEMS
  FROM fct_order_items
  GROUP BY
    CUSTOMER_KEY,
    SHIP_MODE
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    CUSTOMER_KEY ASC,
    SHIP_MODE ASC
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1