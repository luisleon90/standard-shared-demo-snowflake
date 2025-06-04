WITH fct_order_items AS (
  /* order items fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_order_items') }}
), untitled_sql AS (
  SELECT
    *
  FROM fct_order_items
)
SELECT
  *
FROM untitled_sql