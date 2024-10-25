WITH dim_suppliers AS (
  SELECT
    SUPPLIER_KEY,
    SUPPLIER_NAME,
    SUPPLIER_ADDRESS,
    NATION,
    REGION,
    PHONE_NUMBER,
    ACCOUNT_BALANCE
  FROM {{ ref('dim_suppliers') }}
), aggregation_1 AS (
  SELECT
    SUPPLIER_NAME AS SUPPLIER_NAME,
    SUM(ACCOUNT_BALANCE) AS sum_ACCOUNT_BALANCE
  FROM dim_suppliers
  GROUP BY
    1
)
SELECT
  *
FROM aggregation_1