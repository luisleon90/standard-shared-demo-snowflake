WITH inc_orders AS (
  SELECT
    ORDER_ID,
    CUSTOMER_ID,
    STATUS,
    ORDER_DATE,
    MODIFIED_AT
  FROM {{ ref('inc_orders') }}
), dim_customers_v2 AS (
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
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
  FROM {{ ref('dim_customers') }}
), join_1 AS (
  SELECT
    dim_customers_v2.CUSTOMER_KEY,
    dim_customers_v2.REGION,
    dim_customers_v2.NAME,
    dim_customers_v2.ADDRESS,
    dim_customers_v2.NATION,
    dim_customers_v2.PHONE_NUMBER,
    dim_customers_v2.ACCOUNT_BALANCE,
    dim_customers_v2.MARKET_SEGMENT,
    dim_customers_v2.LIFETIME_VALUE,
    dim_customers_v2.IS_HIGH_VALUE,
    dim_customers_v2.IS_MID_VALUE,
    dim_customers_v2.IS_LOW_VALUE,
    inc_orders.ORDER_ID,
    inc_orders.CUSTOMER_ID,
    inc_orders.STATUS,
    inc_orders.ORDER_DATE,
    inc_orders.MODIFIED_AT
  FROM dim_customers_v2
  JOIN inc_orders
    ON dim_customers_v2.CUSTOMER_KEY = inc_orders.CUSTOMER_ID
), filter_1 AS (
  SELECT
    account_balance,
    modified_at,
    is_low_value,
    name,
    lifetime_value,
    is_high_value,
    region,
    address,
    status,
    is_mid_value,
    order_date,
    order_id,
    phone_number,
    nation,
    customer_id,
    customer_key,
    market_segment
  FROM join_1
  WHERE
    REGION = 'Sweden'
)
SELECT
  *
FROM filter_1