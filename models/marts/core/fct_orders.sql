WITH stg_tpch_orders AS (
  SELECT
    order_key,
    customer_key,
    status_code,
    total_price,
    order_date,
    order_time,
    priority_code,
    clerk_name,
    ship_priority,
    comment
  FROM {{ ref('stg_tpch_orders') }}
), order_items AS (
  SELECT
    ORDER_ITEM_KEY,
    ORDER_KEY,
    CUSTOMER_KEY,
    PART_KEY,
    SUPPLIER_KEY,
    ORDER_DATE,
    ORDER_STATUS_CODE,
    IS_RETURN,
    LINE_NUMBER,
    ORDER_ITEM_STATUS_CODE,
    SHIP_DATE,
    COMMIT_DATE,
    RECEIPT_DATE,
    SHIP_MODE,
    EXTENDED_PRICE,
    QUANTITY,
    BASE_PRICE,
    DISCOUNT_PERCENTAGE,
    DISCOUNTED_PRICE,
    GROSS_ITEM_SALES_AMOUNT,
    DISCOUNTED_ITEM_SALES_AMOUNT,
    ITEM_DISCOUNT_AMOUNT,
    TAX_RATE,
    ITEM_TAX_AMOUNT,
    NET_ITEM_SALES_AMOUNT
  FROM {{ ref('order_items') }}
), formula_1 AS (
  SELECT
    *,
    is_return = TRUE AS agg__4a242b59_ad19_45ec_ab7b_8279cc661fb8
  FROM order_items
), aggregation_1 AS (
  SELECT
    order_key,
    SUM(gross_item_sales_amount) AS gross_item_sales_amount,
    SUM(item_discount_amount) AS item_discount_amount,
    SUM(item_tax_amount) AS item_tax_amount,
    SUM(net_item_sales_amount) AS net_item_sales_amount,
    COUNT_IF(agg__4a242b59_ad19_45ec_ab7b_8279cc661fb8) AS return_count
  FROM formula_1
  GROUP BY
    order_key
), join_1 AS (
  SELECT
    stg_tpch_orders.order_key,
    stg_tpch_orders.customer_key,
    stg_tpch_orders.status_code,
    stg_tpch_orders.total_price,
    stg_tpch_orders.order_date,
    stg_tpch_orders.order_time,
    stg_tpch_orders.priority_code,
    stg_tpch_orders.clerk_name,
    stg_tpch_orders.ship_priority,
    stg_tpch_orders.comment,
    aggregation_1.order_key AS order_key_1,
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
)
SELECT
  *
FROM order_1