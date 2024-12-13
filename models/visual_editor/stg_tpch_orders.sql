WITH model_1 AS (
  SELECT
    o_orderkey,
    o_orderdate,
    o_ordertime,
    o_custkey,
    o_orderstatus,
    o_totalprice,
    o_orderpriority,
    o_clerk,
    o_shippriority,
    o_comment
  FROM {{ source('tpch_now', 'orders') }}
), formula_1 AS (
  SELECT
    *,
    o_orderkey AS order_key,
    o_custkey AS customer_key,
    o_orderstatus AS status_code,
    o_totalprice AS total_price,
    o_orderdate AS order_date,
    o_ordertime AS order_time,
    o_orderpriority AS priority_code,
    o_clerk AS clerk_name,
    o_shippriority AS ship_priority,
    o_comment AS comment
  FROM model_1
)
SELECT
  *
FROM formula_1