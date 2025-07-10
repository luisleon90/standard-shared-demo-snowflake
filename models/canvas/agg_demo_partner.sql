SELECT 
    order_date, 
    customer_key, 
    COUNT(DISTINCT order_key) AS total_orders, 
    SUM(gross_item_sales_amount) AS total_gross_sales, 
    SUM(item_discount_amount) AS total_discounts, 
    SUM(item_tax_amount) AS total_taxes, 
    SUM(net_item_sales_amount) AS total_net_sales, 
    SUM(return_count) AS total_returns 
FROM {{ ref('fct_orders') }} 
GROUP BY 
    order_date, 
    customer_key 
ORDER BY 
    order_date ASC, 
    customer_key ASC