WITH stg_tpch_orders AS (
  SELECT
    *
  FROM {{ ref('stg_tpch_orders') }}
), dim_customers AS (
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), filter_1 AS (
  SELECT
    CUSTOMER_KEY,
    NET_ITEM_SALES_AMOUNT
  FROM stg_tpch_orders
  WHERE
    ORDER_DATE >= DATEADD(QUARTER, -1, DATE_TRUNC('QUARTER', CURRENT_DATE))
    AND ORDER_DATE < DATE_TRUNC('QUARTER', CURRENT_DATE)
), aggregate_1 AS (
  SELECT
    CUSTOMER_KEY,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_SPENT
  FROM filter_1
  GROUP BY
    CUSTOMER_KEY
), formula AS (
  SELECT
    *,
    snowflake.cortex.sentiment
  FROM aggregate_1
), formula_1 AS (
  SELECT
    CUSTOMER_KEY,
    TOTAL_SPENT,
    RANK() OVER (ORDER BY TOTAL_SPENT DESC) AS RANK
  FROM formula
), join_1 AS (
  SELECT
    dim_customers.NAME,
    dim_customers.REGION,
    formula_1.TOTAL_SPENT,
    formula_1.RANK
  FROM formula_1
  JOIN dim_customers
    ON formula_1.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), filter_2 AS (
  SELECT
    *
  FROM join_1
  WHERE
    RANK <= 50
), order_1 AS (
  SELECT
    *
  FROM filter_2
  ORDER BY
    RANK ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql