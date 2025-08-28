with customer_lifetime as (
    select 
        fct_orders.customer_key,
        min(fct_orders.order_date) as first_order_date,
        max(fct_orders.order_date) as last_order_date,
        count(distinct fct_orders.order_key) as total_orders,
        sum(fct_orders.net_item_sales_amount) as total_spent,
        datediff('day', min(fct_orders.order_date), max(fct_orders.order_date)) as customer_lifetime_days
    from 
        {{ ref('fct_orders') }} as fct_orders
    group by 
        fct_orders.customer_key
)

select 
    customer_lifetime.customer_key,
    dim_customers.name as customer_name,
    customer_lifetime.first_order_date,
    customer_lifetime.last_order_date,
    customer_lifetime.total_orders,
    customer_lifetime.total_spent,
    customer_lifetime.customer_lifetime_days
from 
    customer_lifetime
    inner join {{ ref('dim_customers') }} as dim_customers
        on customer_lifetime.customer_key = dim_customers.customer_key
order by 
    customer_lifetime.total_spent desc