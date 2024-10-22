WITH customer_flags AS (
  SELECT
    CUSTOMER_KEY,
    LIFETIME_VALUE,
    IS_HIGH_VALUE,
    IS_MID_VALUE,
    IS_LOW_VALUE
  FROM {{ ref('customer_flags') }}
)
SELECT
  *
FROM customer_flags