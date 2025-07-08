WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), filter_1 AS (
  SELECT
    *
  FROM dim_customers
  WHERE
    ACCOUNT_BALANCE < 0
), formula_1 AS (
  SELECT
    CUSTOMER_KEY,
    NAME,
    ACCOUNT_BALANCE,
    CASE WHEN ACCOUNT_BALANCE < 0 THEN 'Y' ELSE 'N' END AS HAS_NEGATIVE_BALANCE
  FROM filter_1
), order_1 AS (
  SELECT
    *
  FROM formula_1
  ORDER BY
    CUSTOMER_KEY ASC
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1