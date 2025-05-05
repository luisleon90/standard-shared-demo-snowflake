WITH order_items AS (
  SELECT
    *
  FROM {{ ref('order_items') }}
), stg_tpch_regions AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_regions') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), join_1 AS (
  SELECT
    order_items.ORDER_KEY,
    order_items.CUSTOMER_KEY,
    order_items.ORDER_DATE,
    order_items.GROSS_ITEM_SALES_AMOUNT
  FROM order_items
  LEFT JOIN dim_customers
    ON ORDERS.CUSTOMER_KEY = CUSTOMERS.CUSTOMER_KEY
), join_2 AS (
  SELECT
    stg_tpch_regions.NAME AS REGION_NAME,
    join_1.ORDER_KEY,
    join_1.CUSTOMER_KEY,
    join_1.ORDER_DATE,
    join_1.GROSS_ITEM_SALES_AMOUNT
  FROM join_1
  LEFT JOIN stg_tpch_regions
    ON CUSTOMERS.REGION = REGIONS.NAME
), aggregate_1 AS (
  SELECT
    REGION_NAME,
    COUNT(DISTINCT ORDER_KEY) AS TOTAL_ORDERS,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_SALES
  FROM join_2
  GROUP BY
    REGION_NAME
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    TOTAL_SALES DESC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated