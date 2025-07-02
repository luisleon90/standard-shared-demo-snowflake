WITH csv_3_csv AS (
  SELECT
    *
  FROM {{ source('uploads', 'csv_3_csv') }}
), stg_csv_3_sql AS (
  SELECT
    *
  FROM csv_3_csv
)
SELECT
  *
FROM stg_csv_3_sql