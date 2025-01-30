{{
    config(
        materialized='table'
    )
}}

WITH customer_orders AS (
    SELECT 
        o.customer_key,
        o.order_date,
        o.NET_ITEM_SALES_AMOUNT 
    FROM 
        {{ ref('fct_orders') }} o
    JOIN 
        {{ ref('dim_customers') }} c
    ON 
        o.customer_key = c.customer_key
),
lifetime_sales AS (
    SELECT 
        customer_key,
        SUM(NET_ITEM_SALES_AMOUNT) AS total_sales,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date,
        DATEDIFF('day', MIN(order_date), MAX(order_date)) AS customer_lifetime_days,
        CASE 
            WHEN DATEDIFF('day', MIN(order_date), MAX(order_date)) < 365 THEN 'New'
            WHEN DATEDIFF('day', MIN(order_date), MAX(order_date)) BETWEEN 365 AND 730 THEN 'Established'
            ELSE 'Loyal'
        END AS customer_segment
    FROM 
        customer_orders
    GROUP BY 
        customer_key
)
SELECT 
    customer_key,
    total_sales, -- Calculé en Euro
    first_order_date,
    last_order_date,
    customer_lifetime_days,
    customer_segment

FROM 
    lifetime_sales
