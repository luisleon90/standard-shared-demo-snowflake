WITH dim_customers AS (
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
), formula_1 AS (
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
    IS_LOW_VALUE,
    CASE WHEN account_balance < 0 THEN 1 ELSE 0 END AS customer_status
  FROM dim_customers
), filter_1 AS (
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
    IS_LOW_VALUE,
    customer_status
  FROM formula_1
  WHERE
    customer_status = 1
)
SELECT
  *
FROM filter_1