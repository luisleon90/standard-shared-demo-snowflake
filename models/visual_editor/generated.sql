WITH dim_customers AS (
  SELECT
    REGION,
    NATION,
    CUSTOMER_KEY
  FROM {{ ref('dim_customers') }}
), aggregate_1 AS (
  SELECT
    REGION,
    NATION,
    COUNT(CUSTOMER_KEY) AS CUSTOMER_COUNT
  FROM dim_customers
  GROUP BY
    REGION,
    NATION
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    CUSTOMER_COUNT DESC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated