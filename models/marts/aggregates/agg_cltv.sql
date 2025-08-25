with customer_orders as (
    select 
        customer_key,
        count(distinct order_key) as total_orders,
        sum(net_item_sales_amount) as total_spent,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date
    from {{ ref('fct_orders') }}
    group by customer_key
)

select 
    co.customer_key,
    co.total_orders,
    co.total_spent,
    co.first_order_date,
    co.last_order_date,
    datediff('day', co.first_order_date, co.last_order_date) as customer_lifetime_days
from 
    customer_orders co
order by 
    co.total_spent desc