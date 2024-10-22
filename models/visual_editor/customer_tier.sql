WITH stg_tpch_customers AS (
  SELECT
    customer_key,
    name,
    address,
    nation_key,
    phone_number,
    account_balance,
    market_segment,
    comment
  FROM {{ ref('stg_tpch_customers') }}
), stg_tpch_orders AS (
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
), join_1 AS (
  SELECT
    stg_tpch_customers.customer_key,
    stg_tpch_customers.name,
    stg_tpch_customers.address,
    stg_tpch_customers.nation_key,
    stg_tpch_customers.phone_number,
    stg_tpch_customers.account_balance,
    stg_tpch_customers.market_segment,
    stg_tpch_customers.comment,
    stg_tpch_orders.order_key,
    stg_tpch_orders.customer_key AS customer_key_1,
    stg_tpch_orders.status_code,
    stg_tpch_orders.total_price,
    stg_tpch_orders.order_date,
    stg_tpch_orders.order_time,
    stg_tpch_orders.priority_code,
    stg_tpch_orders.clerk_name,
    stg_tpch_orders.ship_priority,
    stg_tpch_orders.comment AS comment_1
  FROM stg_tpch_customers
  JOIN stg_tpch_orders
    ON stg_tpch_customers.customer_key = stg_tpch_orders.customer_key
), formula_1 AS (
  SELECT
    order_date,
    status_code,
    phone_number,
    market_segment,
    order_key,
    clerk_name,
    ship_priority,
    comment,
    total_price,
    customer_key_1,
    customer_key,
    priority_code,
    account_balance,
    address,
    comment_1,
    name,
    order_time,
    nation_key,
    CASE
      WHEN lifetime_value <= 200000
      THEN 'tier1'
      WHEN lifetime_value > 2000000
      THEN 'tier2'
      WHEN lifetime_value BETWEEN 1000000 AND 1999999
      THEN 'tier3'
      WHEN lifetime_value BETWEEN 0 AND 999999
      THEN 'tier4'
    END AS tier_name
  FROM join_1
), aggregate_1 AS (
  SELECT
    customer_key AS customer_key,
    tier_name AS tier_name,
    SUM(total_price) AS lifetime_value
  FROM formula_1
  GROUP BY
    1,
    2
)
SELECT
  *
FROM aggregate_1