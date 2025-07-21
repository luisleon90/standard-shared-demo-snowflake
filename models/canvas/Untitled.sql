WITH fct_orders AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS LIFETIME_VALUE
  FROM fct_orders
  GROUP BY
    CUSTOMER_KEY
), rename_1 AS (
  SELECT
    CUSTOMER_KEY,
    LIFETIME_VALUE
  FROM aggregate_1
), rename_3 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS CL_CUSTOMER_KEY)
  FROM rename_1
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
  FROM rename_1
), rename_2 AS (
  SELECT
    CUSTOMER_KEY AS CT_CUSTOMER_KEY,
    TIER_NAME
  FROM formula_1
), join_1 AS (
  SELECT
    *
  FROM rename_3
  LEFT JOIN rename_2
    ON rename_3.CL_CUSTOMER_KEY = rename_2.CT_CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    LIFETIME_VALUE DESC
), rename_4 AS (
  SELECT
    CL_CUSTOMER_KEY AS CUSTOMER_KEY,
    LIFETIME_VALUE,
    TIER_NAME
  FROM order_1
), untitled_sql AS (
  SELECT
    *
  FROM rename_4
)
SELECT
  *
FROM untitled_sql