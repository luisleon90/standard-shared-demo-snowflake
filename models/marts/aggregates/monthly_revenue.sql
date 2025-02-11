WITH input_model_1 AS (
  SELECT
    *
  FROM {{ ref('fct_orders') }}
), input_model_2 AS (
  SELECT
    *
  FROM {{ ref('order_items') }}
), join_1 AS (
  SELECT
    *
  FROM input_model_1
  JOIN input_model_2
    ON input_model_1.ORDER_KEY = input_model_2.ORDER_KEY
    AND input_model_1.CUSTOMER_KEY = input_model_2.CUSTOMER_KEY
), filter_1 AS (
  SELECT
    *
  FROM join_1
  WHERE
    (
      SHIP_DATE >= '2018-01-01' AND SHIP_DATE <= '2018-12-31'
    )
    AND PRIORITY_CODE = '1-URGENT'
), formula_1 AS (
  SELECT
    *,
    MONTH(SHIP_DATE) AS ship_month
  FROM filter_1
), aggregation_1 AS (
  SELECT
    ship_month,
    MAX(BASE_PRICE) AS max_BASE_PRICE,
    MAX(DISCOUNT_PERCENTAGE) AS max_DISCOUNT_PERCENTAGE,
    SUM(QUANTITY) AS annual_quantity,
    SUM(DISCOUNTED_ITEM_SALES_AMOUNT) AS annual_revenue
  FROM formula_1
  GROUP BY
    ship_month
), monthly_revenue_sql AS (
  SELECT
    *
  FROM aggregation_1
)
SELECT
  *
FROM monthly_revenue_sql