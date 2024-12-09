WITH stg_tpch_orders AS (
  SELECT
    ORDER_KEY,
    CUSTOMER_KEY,
    STATUS_CODE,
    TOTAL_PRICE,
    ORDER_DATE,
    ORDER_TIME,
    PRIORITY_CODE,
    CLERK_NAME,
    SHIP_PRIORITY,
    COMMENT
  FROM {{ ref('stg_tpch_orders') }}
), order_items AS (
  SELECT
    order_item_key,
    order_key,
    customer_key,
    part_key,
    supplier_key,
    order_date,
    order_status_code,
    is_return,
    line_number,
    order_item_status_code,
    ship_date,
    commit_date,
    receipt_date,
    ship_mode,
    extended_price,
    quantity,
    base_price,
    discount_percentage,
    discounted_price,
    gross_item_sales_amount,
    discounted_item_sales_amount,
    item_discount_amount,
    tax_rate,
    item_tax_amount,
    net_item_sales_amount
  FROM {{ ref('order_items') }}
), formula_1 AS (
  SELECT
    *,
    is_return = TRUE AS agg__810bd9c3_64b9_4eb2_8508_ec5913e9e7c6
  FROM order_items
), aggregation_1 AS (
  SELECT
    order_key,
    SUM(gross_item_sales_amount) AS gross_item_sales_amount,
    SUM(item_discount_amount) AS item_discount_amount,
    SUM(item_tax_amount) AS item_tax_amount,
    SUM(net_item_sales_amount) AS net_item_sales_amount,
    COUNT_IF(agg__810bd9c3_64b9_4eb2_8508_ec5913e9e7c6) AS return_count
  FROM formula_1
  GROUP BY
    order_key
), join_1 AS (
  SELECT
    stg_tpch_orders.ORDER_KEY,
    stg_tpch_orders.CUSTOMER_KEY,
    stg_tpch_orders.STATUS_CODE,
    stg_tpch_orders.TOTAL_PRICE,
    stg_tpch_orders.ORDER_DATE,
    stg_tpch_orders.ORDER_TIME,
    stg_tpch_orders.PRIORITY_CODE,
    stg_tpch_orders.CLERK_NAME,
    stg_tpch_orders.SHIP_PRIORITY,
    stg_tpch_orders.COMMENT,
    aggregation_1.order_key,
    aggregation_1.gross_item_sales_amount,
    aggregation_1.item_discount_amount,
    aggregation_1.item_tax_amount,
    aggregation_1.net_item_sales_amount,
    aggregation_1.return_count
  FROM stg_tpch_orders
  JOIN aggregation_1
    ON stg_tpch_orders.order_key = aggregation_1.order_key
), formula_2 AS (
  SELECT
    *,
    1 AS order_count
  FROM join_1
), order_1 AS (
  SELECT
    *
  FROM formula_2
  ORDER BY
    order_date ASC
), aggregation_2 AS (
  SELECT
    SUM(item_discount_amount) AS sum_item_discount_amount
  FROM order_1
)
SELECT
  *
FROM aggregation_2