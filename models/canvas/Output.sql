WITH model AS (
  /* order items fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_order_items') }}
), aggregation AS (
  SELECT
    ORDER_DATE,
    SUM(BASE_PRICE) AS sum_BASE_PRICE
  FROM model
  GROUP BY
    ORDER_DATE
), output AS (
  SELECT
    *
  FROM aggregation
)
SELECT
  *
FROM output