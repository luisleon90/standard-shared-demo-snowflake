select 
    date_trunc(fct_order_items.order_date, month) as order_month
    , sum(fct_order_items.gross_item_sales_amount) as gross_revenue
from {{ ref('fct_order_items') }}
group by 1