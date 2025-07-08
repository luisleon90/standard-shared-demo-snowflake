WITH fct_orders AS (
  SELECT
    CUSTOMER_KEY AS CUSTOMER_ID,
    ORDER_DATE,
    GROSS_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT,
    RETURN_COUNT
  FROM {{ ref('fct_orders') }}
), agg_daily_returned_orders AS (
  SELECT
    DS AS ORDER_DATE,
    Y AS DAILY_RETURNS
  FROM {{ ref('agg_daily_returned_orders') }}
), join_1 AS (
  SELECT
    fct_orders.ORDER_DATE,
    fct_orders.CUSTOMER_ID,
    fct_orders.GROSS_ITEM_SALES_AMOUNT,
    fct_orders.ITEM_DISCOUNT_AMOUNT,
    fct_orders.ITEM_TAX_AMOUNT,
    fct_orders.NET_ITEM_SALES_AMOUNT,
    fct_orders.RETURN_COUNT,
    agg_daily_returned_orders.DAILY_RETURNS
  FROM fct_orders
  LEFT JOIN agg_daily_returned_orders
    USING (ORDER_DATE)
), formula_1 AS (
  SELECT
    *,
    COALESCE(SUM(DAILY_RETURNS), 0) AS DAILY_RETURNS
  FROM join_1
), aggregate_1 AS (
  SELECT
    ORDER_DATE,
    CUSTOMER_ID,
    SUM(GROSS_ITEM_SALES_AMOUNT) AS TOTAL_GROSS_SALES,
    SUM(ITEM_DISCOUNT_AMOUNT) AS TOTAL_DISCOUNTS,
    SUM(ITEM_TAX_AMOUNT) AS TOTAL_TAXES,
    SUM(NET_ITEM_SALES_AMOUNT) AS TOTAL_NET_SALES,
    SUM(RETURN_COUNT) AS TOTAL_RETURNS
  FROM formula_1
  GROUP BY
    ORDER_DATE,
    CUSTOMER_ID
), order_1 AS (
  SELECT
    *
  FROM aggregate_1
  ORDER BY
    ORDER_DATE ASC,
    CUSTOMER_ID ASC
), output_1 AS (
  SELECT
    *
  FROM order_1
)
SELECT
  *
FROM output_1