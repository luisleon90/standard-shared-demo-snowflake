WITH dim_customers AS (
  SELECT
    *
  FROM {{ ref('dim_customers') }}
), fct_order_items AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), filter_1 AS (
  SELECT
    CUSTOMER_KEY,
    NAME,
    LIFETIME_VALUE
  FROM dim_customers
  WHERE
    LIFETIME_VALUE = (
      SELECT
        MAX(LIFETIME_VALUE)
      FROM {{ ref('dim_customers') }}
    )
), formula_1 AS (
  SELECT
    CUSTOMER_KEY,
    ORDER_DATE,
    ROW_NUMBER() OVER (PARTITION BY CUSTOMER_KEY ORDER BY ORDER_DATE DESC) AS RN
  FROM fct_order_items
), join_1 AS (
  SELECT
    filter_1.CUSTOMER_KEY,
    filter_1.NAME,
    filter_1.LIFETIME_VALUE,
    formula_1.ORDER_DATE
  FROM filter_1
  LEFT JOIN formula_1
    ON filter_1.CUSTOMER_KEY = formula_1.CUSTOMER_KEY
), order_1 AS (
  SELECT
    *
  FROM join_1
  ORDER BY
    LIFETIME_VALUE ASC
), untitled_sql AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM untitled_sql