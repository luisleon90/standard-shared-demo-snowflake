{{
    config(
        materialized='table'
    )
}}



WITH customer_orders AS (
    SELECT 
        c.customer_key,
        o.order_date,
        o.net_item_sales_amount
    FROM 
        {{ ref('fct_orders') }} o
    JOIN 
        {{ ref('dim_customers') }} c
    ON 
        o.customer_key = c.customer_key
),
customer_lifetime_sales AS (
    SELECT 
        customer_key,
        SUM(net_item_sales_amount) AS total_sales,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date,
        DATEDIFF('day', MIN(order_date), MAX(order_date)) AS customer_lifetime_days,
        CASE 
            WHEN DATEDIFF('day', MIN(order_date), MAX(order_date)) < 365 THEN 'New'
            WHEN DATEDIFF('day', MIN(order_date), MAX(order_date)) BETWEEN 365 AND 1095 THEN 'Established'
            ELSE 'Loyal'
        END AS customer_segment
    FROM 
        customer_orders
    GROUP BY 
        customer_key
)

SELECT 
    customer_key,
    total_sales,
    first_order_date,
    last_order_date,
    customer_lifetime_days,
    customer_segment
FROM 
    customer_lifetime_sales
