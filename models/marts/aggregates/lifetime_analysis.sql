{{
    config(
        materialized='table'
    )
}}


WITH customer_orders AS (
    SELECT 
        c.customer_key,
        o.NET_ITEM_SALES_AMOUNT,
        o.ORDER_DATE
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
        SUM(NET_ITEM_SALES_AMOUNT) AS total_sales_amount,
        MIN(ORDER_DATE) AS first_order_date,
        MAX(ORDER_DATE) AS last_order_date,
        DATEDIFF('day', MIN(ORDER_DATE), MAX(ORDER_DATE)) AS customer_lifetime_days,
        CASE 
            WHEN DATEDIFF('day', MIN(ORDER_DATE), MAX(ORDER_DATE)) < 30 THEN 'New'
            WHEN DATEDIFF('day', MIN(ORDER_DATE), MAX(ORDER_DATE)) BETWEEN 30 AND 365 THEN 'Established'
            ELSE 'Loyal'
        END AS customer_segment
    FROM 
        customer_orders
    GROUP BY 
        customer_key
)

SELECT 
    customer_key,
    total_sales_amount,
    first_order_date,
    last_order_date,
    customer_lifetime_days,
    customer_segment
FROM 
    customer_lifetime_sales