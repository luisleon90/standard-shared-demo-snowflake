select order_date, sum(gross_item_sales_amount) as total_sales
from {{ ref('fct_orders') }}
group by order_date