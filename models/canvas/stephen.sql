WITH input AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), fct_order_items AS (
  /* order items fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_order_items') }}
), join_1 AS (
  SELECT
    *
  FROM input
  LEFT JOIN fct_order_items
    USING (ORDER_KEY)
), stephen_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM stephen_sql