WITH customer_sales AS (
    SELECT 
        c.customer_key,
        o.NET_ITEM_SALES_AMOUNT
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
        SUM(NET_ITEM_SALES_AMOUNT) AS total_sales
    FROM 
        customer_sales
    GROUP BY 
        customer_key
)

SELECT 
    customer_key,
    total_sales
FROM 
    customer_lifetime_sales