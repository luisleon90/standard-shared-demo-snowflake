WITH dim_parts AS (
  SELECT
    *
  FROM {{ ref('dim_parts') }}
), formula_1 AS (
  SELECT
    PART_KEY,
    MANUFACTURER,
    NAME,
    BRAND,
    TYPE,
    SIZE,
    CONTAINER,
    RETAIL_PRICE,
    RANK() OVER (PARTITION BY TYPE ORDER BY RETAIL_PRICE DESC) AS PRICE_RANK
  FROM dim_parts
), order_1 AS (
  SELECT
    *
  FROM formula_1
  ORDER BY
    TYPE ASC,
    PRICE_RANK ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql