{{
    config(
        materialized='view'
    )
}}

with customer_sales as (
    select
        c.customer_key,
        o.order_date,
        min(o.order_date) as first_order_date,
        max(o.order_date) as last_order_date,
        sum(o.net_item_sales_amount) as total_sales_amount
    from
        {{ ref('fct_orders') }} as o
    inner join
        {{ ref('dim_customers') }} as c
    on
        o.customer_key = c.customer_key
    group by
        1,2
)

select
    customer_key,
    total_sales_amount,
    first_order_date,
    last_order_date
from
    customer_sales
