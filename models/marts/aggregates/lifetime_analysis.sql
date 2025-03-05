{{
    config(
        materialized='incremental',
        unique_key='customer_key'
    )
}}

WITH customer_orders AS (
    SELECT 
        o.customer_key,
        o.order_date,
        o.net_item_sales_amount
    FROM 
        {{ ref('fct_orders') }} o
    JOIN 
        {{ ref('dim_customers') }} c
    ON 
        o.customer_key = c.customer_key
),

customer_lifetime AS (
    SELECT 
        customer_key,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date,
        COUNT(DISTINCT order_date) AS order_count,
        SUM(net_item_sales_amount) AS total_net_item_sales_amount
    FROM 
        customer_orders
    GROUP BY 
        customer_key
)

SELECT 
    customer_key,
    first_order_date,
    last_order_date,
    order_count,
    total_net_item_sales_amount
FROM 
    customer_lifetime