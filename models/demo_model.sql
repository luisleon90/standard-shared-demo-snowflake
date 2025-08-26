select order_key, 
customer_key, 
order_date, 
ship_date,
datediff(day, order_date, ship_date) as days_between_order_and_ship,
net_item_sales_amount
from {{ ref("fct_order_items") }}
where date_trunc('month', order_date) = date_trunc('month', current_date)
