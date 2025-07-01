WITH jaffle_shop_customers_csv AS (
  SELECT
    *
  FROM {{ source('uploads', 'jaffle_shop_customers_csv') }}
), stg_jaffle_shop_customers_sql AS (
  SELECT
    *
  FROM jaffle_shop_customers_csv
)
SELECT
  *
FROM stg_jaffle_shop_customers_sql