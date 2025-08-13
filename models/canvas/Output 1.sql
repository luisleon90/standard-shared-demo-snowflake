WITH stg_tpch_orders AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_orders') }}
), stg_tpch_line_items AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_line_items') }}
), rename_1 AS (
  SELECT
    ORDER_KEY AS O_ORDER_KEY,
    CUSTOMER_KEY,
    TOTAL_PRICE
  FROM stg_tpch_orders
), rename_2 AS (
  SELECT
    ORDER_KEY AS L_ORDER_KEY,
    EXTENDED_PRICE
  FROM stg_tpch_line_items
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON rename_1.O_ORDER_KEY = rename_2.L_ORDER_KEY
), aggregate_1 AS (
  SELECT
    ORDER_KEY,
    CUSTOMER_KEY,
    SUM(EXTENDED_PRICE) AS BASE_PRICE
  FROM join_1
  GROUP BY
    ORDER_KEY,
    CUSTOMER_KEY
), rename_3 AS (
  SELECT
    O_ORDER_KEY AS ORDER_KEY,
    CUSTOMER_KEY,
    BASE_PRICE
  FROM aggregate_1
), output_1 AS (
  SELECT
    *
  FROM rename_3
)
SELECT
  *
FROM output_1