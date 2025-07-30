WITH inc_orders AS (
  SELECT
    *
  FROM {{ ref('inc_orders') }}
), filter_1 AS (
  SELECT
    *
  FROM inc_orders
  WHERE
    STATUS = 'cancelled' AND MODIFIED_AT >= DATEADD(DAY, -30, CURRENT_DATE)
), aggregate_1 AS (
  SELECT
    CUSTOMER_ID
  FROM filter_1
  GROUP BY
    CUSTOMER_ID
), untitled_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM untitled_sql