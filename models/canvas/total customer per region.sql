WITH dim_customers AS (
  SELECT
    REGION,
    CUSTOMER_KEY
  FROM {{ ref('dim_customers', v=2) }}
), aggregate_1 AS (
  SELECT
    REGION,
    COUNT(CUSTOMER_KEY) AS CUSTOMER_COUNT
  FROM dim_customers
  GROUP BY
    REGION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    CUSTOMER_COUNT DESC
), total_customer_per_region AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM total_customer_per_region