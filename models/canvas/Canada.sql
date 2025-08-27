WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), customer_tier AS (
  SELECT
    *
  FROM {{ ref('customer_tier') }}
), rename_1 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS C_CUSTOMER_KEY, LIFETIME_VALUE AS C_LIFETIME_VALUE)
  FROM dim_customers
), rename_2 AS (
  SELECT
    *
    RENAME (CUSTOMER_KEY AS CT_CUSTOMER_KEY, LIFETIME_VALUE AS CT_LIFETIME_VALUE)
  FROM customer_tier
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON rename_1.C_CUSTOMER_KEY = rename_2.CT_CUSTOMER_KEY
), filter_1 AS (
  SELECT
    *
  FROM join_1
  WHERE
    NATION = 'CANADA'
), order_1 AS (
  SELECT
    *
  FROM filter_1
  ORDER BY
    C_LIFETIME_VALUE DESC
  LIMIT 10
), rename_3 AS (
  SELECT
    C_CUSTOMER_KEY AS CUSTOMER_KEY,
    NAME,
    REGION,
    NATION,
    PHONE_NUMBER,
    ACCOUNT_BALANCE,
    MARKET_SEGMENT,
    C_LIFETIME_VALUE AS LIFETIME_VALUE,
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE,
    TIER_NAME
  FROM order_1
), canada_sql AS (
  SELECT
    *
  FROM rename_3
)
SELECT
  *
FROM canada_sql