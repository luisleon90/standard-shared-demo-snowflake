SELECT 
    DATE_TRUNC('month', order_date) AS month,
    SUM(net_item_sales_amount) AS total_net_sales,
    SUM(net_item_sales_amount) > 1000 AS is_sales_over_1000
FROM 
    {{ ref('fct_order_items') }}
GROUP BY 
    month
ORDER BY 
    month
