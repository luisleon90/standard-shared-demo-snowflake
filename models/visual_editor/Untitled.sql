WITH dim_customers_v2 AS (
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
), aggregate_1 AS (
  SELECT
    REGION AS REGION
  FROM dim_customers_v2
  GROUP BY
    1
)
SELECT
  *
FROM aggregate_1