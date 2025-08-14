WITH fct_order_items AS (
  /* sdfd */
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), formula_1 AS (
  SELECT
    *,
    DATE_TRUNC('MONTH', ORDER_DATE) AS ORDER_MONTH,
    1.0 * RETURNED_ORDERS / NULLIF(COUNT(ORDER_ITEM_KEY), 0) AS RETURN_RATE,
    CASE WHEN IS_RETURN THEN ORDER_ITEM_KEY ELSE NULL END AS AGG_RETURNED_ORDERS_INPUT
  FROM fct_order_items
), aggregate_1 AS (
  SELECT
    ORDER_MONTH,
    COUNT(AGG_RETURNED_ORDERS_INPUT) AS RETURNED_ORDERS,
    COUNT(*) AS ROW_COUNT
  FROM formula_1
  GROUP BY
    ORDER_MONTH
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    ORDER_MONTH DESC
), agg_returned_orders_by_month AS (
  SELECT
    ORDER_MONTH,
    RETURNED_ORDERS,
    RETURN_RATE,
    ROW_COUNT
  FROM order_1
)
SELECT
  *
FROM agg_returned_orders_by_month