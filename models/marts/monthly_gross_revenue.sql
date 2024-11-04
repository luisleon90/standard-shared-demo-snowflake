SELECT 
    DATEADD(MONTH, DATEDIFF(MONTH, 0, fct_order_items.order_date), 0) AS order_month,
    SUM(fct_order_items.gross_item_sales_amount) AS gross_revenue
FROM {{ ref('fct_order_items') }}
GROUP BY DATEADD(MONTH, DATEDIFF(MONTH, 0, fct_order_items.order_date), 0)
