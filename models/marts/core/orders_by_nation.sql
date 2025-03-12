{{
    config(
        post_hook="{{ grant_permissions(this) }}"
    )
}}
SELECT 
    fct_orders.*,
    dim_customers.nation,
    dim_customers.region,
    dim_customers.market_segment
FROM 
    {{ ref('fct_orders') }} AS fct_orders
JOIN 
    {{ ref('dim_customers') }} AS dim_customers
ON 
    fct_orders.customer_key = dim_customers.customer_key