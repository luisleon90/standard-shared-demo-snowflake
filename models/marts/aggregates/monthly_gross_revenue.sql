select 
    date_trunc(MONTH, fct_order_items.order_date) as order_month
    , sum(fct_order_items.gross_item_sales_amount) as gross_revenue
    , count(distinct customer_key) as monthly_active_user
from {{ ref('fct_order_items') }}
group by 1
order by order_month desc

