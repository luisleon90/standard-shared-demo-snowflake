-- models/customer_aggregate_metrics.sql
{{
    config(
        materialized='view'
    )
}}

WITH customer_orders AS (
   SELECT
       c.customer_key,
       c.lifetime_value,
       COUNT(o.order_key) AS total_orders,
       MIN(o.order_date) AS first_order_date,
       SUM(o.gross_item_sales_amount) AS total_gross_sales,
       SUM(o.net_item_sales_amount) AS total_net_sales,
       SUM(o.item_discount_amount) AS total_discount_amount,
       SUM(o.item_tax_amount) AS total_tax_amount,
       AVG(o.net_item_sales_amount) AS avg_order_value
   FROM
       {{ ref('dim_customers') }} AS c
   LEFT JOIN
       {{ ref('fct_orders') }} AS o
   ON
       c.customer_key = o.customer_key
   GROUP BY
       c.customer_key, c.lifetime_value
),


customer_lifetime AS (
   SELECT
       customer_key,
       lifetime_value,
       total_orders,
       first_order_date,
       DATEDIFF('day', first_order_date, CURRENT_DATE) AS days_as_customer,
       total_gross_sales,
       total_net_sales,
       total_discount_amount,
       total_tax_amount,
       avg_order_value
   FROM
       customer_orders
)


SELECT
   customer_key,
   lifetime_value,
   total_orders,
   days_as_customer,
   total_gross_sales,
   total_net_sales,
   total_discount_amount,
   total_tax_amount,
   avg_order_value
FROM
   customer_lifetime
ORDER BY
   customer_key
