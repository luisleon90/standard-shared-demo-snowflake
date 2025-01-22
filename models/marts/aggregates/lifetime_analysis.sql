{{
    config(
        materialized='table'
    )
}}


with customer_orders as (
    select 
        c.customer_key,
        o.order_date,
        o.net_item_sales_amount --- this calculated in €
    from 
        {{ ref('fct_orders') }} o
    join 
        {{ ref('dim_customers') }} c
    on 
        o.customer_key = c.customer_key
),

customer_lifetime_sales as (
    select 
        customer_key,
        sum(net_item_sales_amount) as total_sales_amount,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date)) as customer_lifetime_days
    from 
        customer_orders
    group by 
        customer_key
)

select 
    customer_key,
    total_sales_amount,
    first_order_date,
    last_order_date,
    customer_lifetime_days
from 
    customer_lifetime_sales

