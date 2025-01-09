select
    DATE_TRUNC('month', order_date) as month,
    SUM(net_item_sales_amount) as total_net_sales
from
    {{ ref('fct_order_items') }}
group by
    month
order by
    month
