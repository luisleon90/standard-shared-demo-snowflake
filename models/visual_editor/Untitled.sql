WITH stg_tpch_orders AS (
  SELECT
    ORDER_KEY,
    CUSTOMER_KEY,
    STATUS_CODE,
    TOTAL_PRICE,
    ORDER_DATE,
    ORDER_TIME,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    COMMENT
  FROM {{ ref('stg_tpch_orders') }}
), stg_tpch_customers AS (
  SELECT
    CUSTOMER_KEY,
    NAME,
    ADDRESS,
    NATION_KEY,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    COMMENT
  FROM {{ ref('stg_tpch_customers') }}
), join_1 AS (
  SELECT
    stg_tpch_customers.CUSTOMER_KEY,
    stg_tpch_customers.NAME,
    stg_tpch_customers.ADDRESS,
    stg_tpch_customers.NATION_KEY,
    stg_tpch_customers.PHONE_NUMBER,
    stg_tpch_customers.ACCOUNT_BALANCE,
    stg_tpch_customers.MARKET_SEGMENT,
    stg_tpch_customers.COMMENT,
    stg_tpch_orders.ORDER_KEY,
    stg_tpch_orders.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    stg_tpch_orders.STATUS_CODE,
    stg_tpch_orders.TOTAL_PRICE,
    stg_tpch_orders.ORDER_DATE,
    stg_tpch_orders.ORDER_TIME,
    stg_tpch_orders.PRIORITY_CODE,
    stg_tpch_orders.CLERK_NAME,
    stg_tpch_orders.SHIP_PRIORITY,
    stg_tpch_orders.COMMENT AS COMMENT_1
  FROM stg_tpch_customers
  JOIN stg_tpch_orders
    ON stg_tpch_customers.CUSTOMER_KEY = stg_tpch_orders.CUSTOMER_KEY
), aggregate_1 AS (
  SELECT
    TOTAL_PRICE AS TOTAL_PRICE,
    CUSTOMER_KEY AS CUSTOMER_KEY
  FROM join_1
  GROUP BY
    1,
    2
)
SELECT
  *
FROM aggregate_1