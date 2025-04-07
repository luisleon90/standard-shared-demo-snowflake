WITH input_1 AS (
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), input_2 AS (
  SELECT
    *
  FROM {{ ref('analytics', 'fct_orders') }}
), join_1 AS (
  SELECT
    *
  FROM input_1
  JOIN input_2
    ON input_1.CUSTOMER_KEY = input_2.CUSTOMER_KEY
), customers_oders__joined_sql AS (
  SELECT
    *
  FROM join_1
)
SELECT
  *
FROM customers_oders__joined_sql