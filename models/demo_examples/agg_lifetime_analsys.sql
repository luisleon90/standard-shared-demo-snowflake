{{
    config(
        materialized='table'
    )
}}

with customer_orders as (
    select
        customer_key,
        sum(NET_ITEM_SALES_AMOUNT) as total_order_amount,
        count(order_key) as total_orders,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date
    from {{ ref('fct_orders') }}
    group by 1
)

select
    customer_key,
    total_order_amount,
    total_orders,
    first_order_date,
    last_order_date,
    datediff('day', first_order_date, last_order_date) as customer_lifetime_days,
    case
        when total_order_amount > 1000 and total_orders > 10 then 'high_value'
        when total_order_amount between 500 and 1000 and total_orders between 5 and 10 then 'medium_value'
        else 'low_value'
    end as customer_segment
from customer_orders