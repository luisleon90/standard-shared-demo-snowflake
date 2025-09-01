WITH c AS (
  SELECT
    *
  FROM {{ ref('dim_customers', v=2) }}
), oi AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), rename_1 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS C_CUSTOMER_KEY)
  FROM c
), rename_2 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS OI_CUSTOMER_KEY)
  FROM oi
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON rename_1.C_CUSTOMER_KEY = rename_2.OI_CUSTOMER_KEY
), formula_1 AS (
  SELECT
    *,
    DATE_TRUNC('MONTH', ORDER_DATE) AS ORDER_MONTH
  FROM join_1
), aggregate_1 AS (
  SELECT
    C_CUSTOMER_KEY,
    NAME,
    REGION,
    ORDER_MONTH,
    COUNT(ORDER_ITEM_KEY) AS TOTAL_ORDERS
  FROM formula_1
  GROUP BY
    C_CUSTOMER_KEY,
    NAME,
    REGION,
    ORDER_MONTH
), rename_3 AS (
  SELECT
    C_CUSTOMER_KEY AS CUSTOMER_KEY,
    NAME AS CUSTOMER_NAME,
    REGION,
    ORDER_MONTH,
    TOTAL_ORDERS
  FROM aggregate_1
), aggregate_2 AS (
  SELECT
    REGION,
    ORDER_MONTH,
    COUNT(DISTINCT CUSTOMER_KEY) AS TOTAL_CUSTOMERS,
    SUM(TOTAL_ORDERS) AS TOTAL_ORDERS
  FROM rename_3
  GROUP BY
    REGION,
    ORDER_MONTH
), order_1 AS (
  SELECT
    *
  FROM aggregate_2
  ORDER BY
    REGION ASC,
    ORDER_MONTH ASC
), output_1 AS (
  SELECT
    REGION,
    ORDER_MONTH,
    TOTAL_CUSTOMERS,
    TOTAL_ORDERS
  FROM order_1
)
SELECT
  *
FROM output_1