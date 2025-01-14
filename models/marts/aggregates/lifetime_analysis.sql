{{
    config(
        materialized='table',
        transiet = false
    )
}}

WITH customer_orders AS (
    SELECT 
        c.customer_key,
        o.NET_ITEM_SALES_AMOUNT,
        o.order_date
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
        SUM(NET_ITEM_SALES_AMOUNT) AS total_sales,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date,
        DATEDIFF('day', MIN(order_date), MAX(order_date)) AS customer_lifetime_days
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
    customer_lifetime_days
FROM 
    customer_lifetime_sales