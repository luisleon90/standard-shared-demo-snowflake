WITH fct_order_items AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), filter_1 AS (
  SELECT
    *
  FROM fct_order_items
  WHERE
    IS_RETURN = TRUE
), formula_1 AS (
  SELECT
    *,
    DATE_PART('year', SHIP_DATE) AS SHIP_YEAR
  FROM filter_1
), aggregate_1 AS (
  SELECT
    SHIP_MODE,
    SHIP_YEAR,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_REVENUE
  FROM formula_1
  GROUP BY
    SHIP_MODE,
    SHIP_YEAR
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    SHIP_MODE ASC,
    SHIP_YEAR ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql