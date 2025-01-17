SELECT 
    fct_orders.*,
    dim_customer.nation,
    dim_customer.region,
    dim_customer.market_segment
FROM 
    {{ ref('fct_orders') }} AS fct_orders
JOIN 
    {{ ref('dim_customers') }} AS dim_customer
ON 
    fct_orders.customer_key = dim_customer.customer_key