WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), fct_orders AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), join_1 AS (
  SELECT
    *
  FROM dim_customers
  JOIN fct_orders
    USING (CUSTOMER_KEY)
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS LTV,
    COUNT(ORDER_KEY) AS TOTAL_ORDERS
  FROM join_1
  GROUP BY
    CUSTOMER_KEY
), rename_1 AS (
  SELECT
    CUSTOMER_KEY,
    LTV,
    TOTAL_ORDERS
  FROM aggregate_1
), formula_1 AS (
  SELECT
    *,
    CASE
      WHEN LTV > 3500000
      THEN 'gold'
      WHEN LTV BETWEEN 2000000 AND 3500000
      THEN 'silver'
      ELSE 'bronze'
    END AS CUSTOMER_TIER
  FROM rename_1
), untitled_sql AS (
  SELECT
    CUSTOMER_KEY,
    LTV,
    TOTAL_ORDERS,
    CUSTOMER_TIER
  FROM formula_1
)
SELECT
  *
FROM untitled_sql