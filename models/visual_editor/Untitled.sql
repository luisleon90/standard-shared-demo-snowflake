WITH dim_customers AS (
  SELECT
    CUSTOMER_KEY,
    REGION,
    NATION,
    MARKET_SEGMENT
  FROM {{ ref('dim_customers', v='2.0') }}
), fct_orders AS (
  SELECT
    ORDER_KEY,
    ORDER_DATE,
    CUSTOMER_KEY,
    STATUS_CODE,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    ORDER_COUNT,
    RETURN_COUNT,
    GROSS_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('fct_orders') }}
), join_1 AS (
  SELECT
    fct_orders.ORDER_KEY,
    fct_orders.ORDER_DATE,
    fct_orders.CUSTOMER_KEY,
    fct_orders.STATUS_CODE,
    fct_orders.PRIORITY_CODE,
    fct_orders.CLERK_NAME,
    fct_orders.SHIP_PRIORITY,
    fct_orders.ORDER_COUNT,
    fct_orders.RETURN_COUNT,
    fct_orders.GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT,
    dim_customers.CUSTOMER_KEY AS CUSTOMER_KEY_1,
    dim_customers.REGION,
    dim_customers.NATION,
    dim_customers.MARKET_SEGMENT
  FROM fct_orders
  JOIN dim_customers
    ON fct_orders.CUSTOMER_KEY = dim_customers.CUSTOMER_KEY
), formula_1 AS (
  SELECT
    *,
    CASE WHEN RETURN_COUNT > 0 THEN TRUE ELSE FALSE END AS has_returns
  FROM join_1
), filter_1 AS (
  SELECT
    *
  FROM formula_1
  WHERE
    has_returns = 'true'
)
SELECT
  *
FROM filter_1