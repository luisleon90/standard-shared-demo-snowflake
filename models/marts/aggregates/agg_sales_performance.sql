{{
    config(
        materialized='table'
    )
}}

with sales_performance as (
    select
        order_key,
        customer_key,
        order_date,
        sum(net_item_sales_amount) as total_sales_amount
    from
        {{ ref('fct_orders') }}
    group by
        1, 2, 3
)

select
    order_key,
    customer_key,
    order_date,
    total_sales_amount
from
    sales_performance