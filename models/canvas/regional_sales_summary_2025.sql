WITH dim_customers AS (
  /* Customer dimensions table */
  SELECT
    *
  FROM {{ ref('analytics', 'dim_customers', v=2) }}
), fct_order_items AS (
  /* Orders data */
  SELECT
    *
  FROM {{ ref('analytics', 'fct_order_items') }}
), formula_a019 AS (
  SELECT
    *,
    COALESCE(region, ' ', nation) AS compound_region
  FROM dim_customers
), formula_20dd AS (
  /* Adding a custom formula */
  SELECT
    *,
    DATE_PART(day, SHIP_DATE) AS ship_day
  FROM fct_order_items
), "join" AS (
  SELECT
    formula_a019.CUSTOMER_KEY,
    formula_a019.REGION,
    formula_a019.NAME,
    formula_a019.NATION,
    formula_a019.MARKET_SEGMENT,
    formula_a019.LIFETIME_VALUE,
    formula_20dd.SHIP_DATE,
    formula_20dd.QUANTITY,
    formula_20dd.DISCOUNTED_PRICE,
    formula_20dd.NET_ITEM_SALES_AMOUNT
  FROM formula_a019
  JOIN formula_20dd
    USING (CUSTOMER_KEY)
), filter AS (
  /* Recent orders only */
  SELECT
    *
  FROM "join"
  WHERE
    SHIP_DATE >= '2025-01-01'
), aggregation AS (
  SELECT
    REGION,
    MARKET_SEGMENT,
    SUM(NET_ITEM_SALES_AMOUNT) AS sum_NET_ITEM_SALES_AMOUNT,
    MAX(DISCOUNTED_PRICE) AS max_DISCOUNTED_PRICE,
    SUM(QUANTITY) AS sum_QUANTITY,
    MAX(SHIP_DATE) AS max_SHIP_DATE,
    AVG(LIFETIME_VALUE) AS avg_LIFETIME_VALUE
  FROM filter
  GROUP BY
    REGION,
    MARKET_SEGMENT
), "order" AS (
  SELECT
    *
  FROM aggregation
  ORDER BY
    REGION ASC,
    MARKET_SEGMENT ASC
), regional_sales_summary_2025_sql AS (
  SELECT
    *
  FROM "order"
)
SELECT
  *
FROM regional_sales_summary_2025_sql