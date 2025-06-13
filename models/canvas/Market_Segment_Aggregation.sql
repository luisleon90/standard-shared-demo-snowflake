WITH fct_orders AS (
  /* orders fact table */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), dim_customers_xyz AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=1) }}
), join_1 AS (
  SELECT
    fct_orders.ORDER_KEY,
    fct_orders.ORDER_DATE,
    fct_orders.ORDER_TIME,
    fct_orders.CUSTOMER_KEY,
    fct_orders.PRIORITY_CODE,
    fct_orders.CLERK_NAME,
    fct_orders.SHIP_PRIORITY,
    fct_orders.ORDER_COUNT,
    fct_orders.RETURN_COUNT,
    fct_orders.GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT,
    dim_customers_xyz.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    dim_customers_xyz.REGION,
    dim_customers_xyz.PHONE_NUMBER,
    dim_customers_xyz.ADDRESS,
    dim_customers_xyz.NATION,
    dim_customers_xyz.ACCOUNT_BALANCE,
    dim_customers_xyz.MARKET_SEGMENT,
    dim_customers_xyz.LIFETIME_VALUE,
    dim_customers_xyz.TIER_NAME
  FROM fct_orders
  JOIN dim_customers_xyz
    ON fct_orders.CUSTOMER_KEY = dim_customers_xyz.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    *,
    LOWER(MARKET_SEGMENT) AS market_segment_lower
  FROM join_1
), aggregate_1 AS (
  SELECT
    market_segment_lower,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS Total_sales
  FROM formula_1
  GROUP BY
    market_segment_lower
), market_segment_aggregation_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM market_segment_aggregation_sql