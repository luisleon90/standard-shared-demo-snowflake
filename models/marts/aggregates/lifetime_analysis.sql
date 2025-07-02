{{
    config(
        materialized='view'
    )
}}


with customer_orders as (
    select
        customer_id,
        sum(net_item_sales_amount) as total_sales_amount,
        count(order_id) as total_orders
    from {{ ref('fct_orders') }}
    group by 1
),

customer_lifetime_value as (
    select
        customer_id,
        total_sales_amount / nullif(total_orders, 0) as average_order_value
    from customer_orders
)

select
    customer_id,
    total_sales_amount,
    total_orders,
    average_order_value
from customer_lifetime_value