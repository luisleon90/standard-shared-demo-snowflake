WITH stg_tpch_customers AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_customers') }}
), stg_tpch_orders AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_orders') }}
), rename_1 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS CUSTOMER_CUSTOMER_KEY, COMMENT AS CUSTOMER_COMMENT)
  FROM stg_tpch_customers
), rename_2 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS ORDERS_CUSTOMER_KEY, COMMENT AS ORDERS_COMMENT)
  FROM stg_tpch_orders
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON rename_1.CUSTOMER_CUSTOMER_KEY = rename_2.ORDERS_CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    CUSTOMER_CUSTOMER_KEY,
    SUM(TOTAL_PRICE) AS LIFETIME_VALUE
  FROM join_1
  GROUP BY
    CUSTOMER_CUSTOMER_KEY
), rename_3 AS (
  SELECT
    CUSTOMER_CUSTOMER_KEY AS CUSTOMER_KEY,
    LIFETIME_VALUE
  FROM aggregate_1
), formula_1 AS (
  SELECT
    *,
    CASE
      WHEN LIFETIME_VALUE <= 200000
      THEN 'tier1'
      WHEN LIFETIME_VALUE > 2000000
      THEN 'tier2'
      WHEN LIFETIME_VALUE BETWEEN 1000000 AND 1999999
      THEN 'tier3'
      WHEN LIFETIME_VALUE BETWEEN 0 AND 999999
      THEN 'tier4'
    END AS TIER_NAME
  FROM rename_3
  LIMIT 1000
), output_1 AS (
  SELECT
    CUSTOMER_KEY,
    LIFETIME_VALUE,
    TIER_NAME
  FROM formula_1
)
SELECT
  *
FROM output_1