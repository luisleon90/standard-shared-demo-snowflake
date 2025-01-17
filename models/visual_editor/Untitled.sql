WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), aggregation_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS sum_GROSS_ITEM_SALES_AMOUNT
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
)
SELECT
  *
FROM aggregation_1