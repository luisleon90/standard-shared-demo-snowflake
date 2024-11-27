{{
    config(
        materialized='table'
    )
}}

WITH customer_sales AS (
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
        SUM(net_item_sales_amount) AS total_sales_amount,
        CASE 
            WHEN SUM(net_item_sales_amount) < 1000 THEN 'Low'
            WHEN SUM(net_item_sales_amount) BETWEEN 1000 AND 5000 THEN 'Medium'
            ELSE 'High'
        END AS sales_segment
    FROM 
        customer_sales
    GROUP BY 
        customer_key
)

SELECT 
    customer_key,
    sales_segment,
    total_sales_amount
FROM 
    customer_lifetime_sales