-- models/customer_lifetime_values.sql


WITH customer_orders AS (
   SELECT
       c.customer_key,
       c.lifetime_value,
       COUNT(o.order_key) AS total_orders,
       MIN(o.order_date) AS first_order_date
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
       DATEDIFF('day', first_order_date, CURRENT_DATE) AS days_as_customer
   FROM
       customer_orders
)


SELECT
   customer_key,
   lifetime_value,
   total_orders,
   days_as_customer
FROM
   customer_lifetime
ORDER BY
   customer_key



