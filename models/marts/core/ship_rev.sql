SELECT 
    ship_mode,
    YEAR(ship_date) AS ship_years,
    SUM(net_item_sales_amount) AS total_revenue
FROM 
    {{ ref('fct_order_items') }}
GROUP BY 
    ship_mode, 
    ship_year
ORDER BY 
    ship_mode, 
    ship_year