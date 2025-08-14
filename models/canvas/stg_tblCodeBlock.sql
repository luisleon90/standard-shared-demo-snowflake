WITH tblcodeblock_csv AS (
  SELECT
    *
  FROM {{ source('uploads', 'tblcodeblock_csv') }}
), stg_tblcodeblock_sql AS (
  SELECT
    *
  FROM tblcodeblock_csv
)
SELECT
  *
FROM stg_tblcodeblock_sql