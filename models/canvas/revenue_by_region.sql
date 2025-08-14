WITH oi AS (
  SELECT
    *
  FROM {{ ref('fct_order_items') }}
), ps AS (
  SELECT
    *
  FROM {{ ref('part_suppliers') }}
), rename_1 AS (
  SELECT
    *
    RENAME (part_key AS oi_part_key, supplier_key AS oi_supplier_key, nation_key AS oi_nation_key)
  FROM oi
), rename_2 AS (
  SELECT
    *
    RENAME (part_key AS ps_part_key, supplier_key AS ps_supplier_key, nation_key AS ps_nation_key)
  FROM ps
), join_1 AS (
  SELECT
    *
  FROM rename_1
  JOIN rename_2
    ON rename_1.oi_part_key = rename_2.ps_part_key
    AND rename_1.oi_supplier_key = rename_2.ps_supplier_key
), aggregate_1 AS (
  SELECT
    ps_nation_key,
    SUM(net_item_sales_amount) AS total_revenue
  FROM join_1
  GROUP BY
    ps_nation_key
), rename_3 AS (
  SELECT
    ps_nation_key AS region,
    total_revenue
  FROM aggregate_1
), revenue_by_region AS (
  SELECT
    *
  FROM rename_3
)
SELECT
  *
FROM revenue_by_region