WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers', v=2) }}
), aggregate_1 AS (
  SELECT
    REGION,
    COUNT(DISTINCT CUSTOMER_KEY) AS TOTAL_CUSTOMERS
  FROM dim_customers
  GROUP BY
    REGION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    REGION ASC
), customers_by_region AS (
  SELECT
    REGION,
    TOTAL_CUSTOMERS
  FROM order_1
)
SELECT
  *
FROM customers_by_region