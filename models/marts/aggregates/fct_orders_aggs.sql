SELECT 
    DATE_TRUNC('month', order_date) AS month,
    SUM(net_item_sales_amount) AS total_net_sales,
    CASE 
        WHEN SUM(net_item_sales_amount) > 28186189.0 THEN TRUE
        ELSE FALSE
    END AS is_over_threshold
FROM 
    {{ ref('fct_order_items') }}
GROUP BY 
    month
ORDER BY 
    month

