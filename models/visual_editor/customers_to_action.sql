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
  FROM {{ ref('dim_customers', v=2) }}
), formula_1 AS (
  SELECT
    *,
    CASE WHEN ACCOUNT_BALANCE < 0 THEN 1 ELSE 0 END AS is_negative_balance
  FROM dim_customers
), filter_1 AS (
  SELECT
    *
  FROM formula_1
  WHERE
    is_negative_balance = 1
)
SELECT
  *
FROM filter_1