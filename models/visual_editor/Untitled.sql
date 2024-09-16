WITH stg_tpch_orders AS (
  SELECT
    ORDER_KEY,
    CUSTOMER_KEY,
    STATUS_CODE,
    TOTAL_PRICE,
    ORDER_DATE,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    COMMENT
  FROM {{ ref('stg_tpch_orders') }}
), dim_customers_v1 AS (
  SELECT
    CUSTOMER_KEY,
    REGION,
    NAME,
    ADDRESS,
    NATION,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    LIFETIME_VALUE,
    TIER_NAME
  FROM {{ ref('dim_customers') }}
), join_1 AS (
  SELECT
    dim_customers_v1.CUSTOMER_KEY,
    dim_customers_v1.REGION,
    dim_customers_v1.NAME,
    dim_customers_v1.ADDRESS,
    dim_customers_v1.NATION,
    dim_customers_v1.PHONE_NUMBER,
    dim_customers_v1.ACCOUNT_BALANCE,
    dim_customers_v1.MARKET_SEGMENT,
    dim_customers_v1.LIFETIME_VALUE,
    dim_customers_v1.TIER_NAME,
    stg_tpch_orders.ORDER_KEY,
    stg_tpch_orders.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    stg_tpch_orders.STATUS_CODE,
    stg_tpch_orders.TOTAL_PRICE,
    stg_tpch_orders.ORDER_DATE,
    stg_tpch_orders.PRIORITY_CODE,
    stg_tpch_orders.CLERK_NAME,
    stg_tpch_orders.SHIP_PRIORITY,
    stg_tpch_orders.COMMENT
  FROM dim_customers_v1
  JOIN stg_tpch_orders
    ON dim_customers_v1.CUSTOMER_KEY = stg_tpch_orders.CUSTOMER_KEY
)
SELECT
  *
FROM join_1