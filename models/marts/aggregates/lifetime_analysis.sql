with customer_orders as (
    select 
        o.customer_key,
        o.order_date,
        o.net_item_sales_amount
    from 
        {{ ref('fct_orders') }} o
    join 
        {{ ref('dim_customers') }} c
    on 
        o.customer_key = c.customer_key
),

customer_lifetime as (
    select 
        customer_key,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date)) as lifetime_days,
        sum(net_item_sales_amount) as total_net_item_sales_amount
    from 
        customer_orders
    group by 
        customer_key
)

select 
    customer_key,
    first_order_date,
    last_order_date,
    lifetime_days,
    total_net_item_sales_amount
from 
    customer_lifetime

