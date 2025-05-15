WITH dim_parts AS (
  SELECT
    *
  FROM {{ ref('dim_parts') }}
), formula_1 AS (
  SELECT
    PRODUCT_TYPE,
    RETAIL_PRICE,
    RANK() OVER (PARTITION BY PRODUCT_TYPE ORDER BY RETAIL_PRICE DESC) AS PRICE_RANK
  FROM dim_parts
), order_1 AS (
  SELECT
    *
  FROM formula_1
  ORDER BY
    TYPE ASC,
    PRICE_RANK ASC
), generated AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM generated