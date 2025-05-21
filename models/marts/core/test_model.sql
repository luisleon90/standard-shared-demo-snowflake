SELECT 
    DATE_TRUNC('month', order_date) AS month,
    SUM(net_item_sales_amount) AS total_net_sales,
    CASE 
        WHEN SUM(net_item_sales_amount) > 1000000 THEN TRUE
        ELSE FALSE
    END AS is_sales_over_million
FROM 
    {{ ref('fct_order_items') }}
GROUP BY 
    month
ORDER BY 
    month
