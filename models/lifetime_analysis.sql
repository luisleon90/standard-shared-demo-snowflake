{{
    config(
        materialized='incremental',
        unique_key='customer_key'
    )
}}
with customer_orders as (
    select 
        c.customer_key,
        o.order_date,
        o.net_item_sales_amount
    from {{ ref('fct_orders') }} o
    join {{ ref('dim_customers') }} c
    on o.customer_key = c.customer_key
),

customer_lifetime_value as (
    select 
        customer_key,
        sum(net_item_sales_amount) as total_sales,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date)) as customer_lifetime_days
    from customer_orders
    group by customer_key
)

select * from customer_lifetime_value