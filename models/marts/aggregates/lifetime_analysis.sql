{{
    config(
        materialized='table'
    )
}}

with customer_sales as (
    select
        c.customer_key,
        o.net_item_sales_amount,
        o.order_date
    from
        {{ ref('fct_orders') }} as o
    inner join
        {{ ref('dim_customers') }} as c
    on
        o.customer_key = c.customer_key
),

customer_lifetime_sales as (
    select
        customer_key,
        sum(net_item_sales_amount) as total_sales_amount,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date)) as lifetime_duration_days
    from
        customer_sales
    group by
        1
)

select
    customer_key,
    total_sales_amount,
    first_order_date,
    last_order_date,
    lifetime_duration_days
from
    customer_lifetime_sales