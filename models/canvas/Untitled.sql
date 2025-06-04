WITH dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), customer_tier AS (
  /* puts customers into tiers (1-4) */
  SELECT
    *
  FROM {{ ref('analytics', 'customer_tier') }}
), join_1 AS (
  SELECT
    dim_customers.CUSTOMER_KEY,
    dim_customers.REGION,
    dim_customers.NAME,
    dim_customers.ADDRESS,
    dim_customers.NATION,
    dim_customers.PHONE_NUMBER,
    dim_customers.ACCOUNT_BALANCE,
    dim_customers.MARKET_SEGMENT,
    dim_customers.LIFETIME_VALUE
  FROM dim_customers
  JOIN customer_tier
    ON dim_customers.CUSTOMER_KEY = customer_tier.CUSTOMER_KEY
), untitled_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM untitled_sql