{{
    config(
        materialized='table'
    )
}}
with customer_lifetime as (
    select 
        customer_key,
        sum(net_item_sales_amount) as lifetime_value,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        count(distinct order_key) as total_orders
    from {{ ref('fct_orders') }}
    group by customer_key
)

select 
    customer_key,
    lifetime_value,
    first_order_date,
    last_order_date,
    total_orders,
    datediff('day', first_order_date, last_order_date) as customer_lifetime_days
from customer_lifetime
order by lifetime_value desc