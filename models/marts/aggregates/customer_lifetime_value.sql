{{
    config(
        materialized='table'
    )
}}

with customer as (
    select * from {{ ref('stg_tpch_customers') }}
),

orders as (
    select * from {{ ref('stg_tpch_orders') }}
),

customer_lifetime_value as (
    select
        customer.customer_key,
        sum(orders.total_price) as lifetime_value
    from customer
    inner join orders
        on customer.customer_key = orders.cutomer_key
    group by customer.customer_key
)

select
    customer_key,
    lifetime_value
from
    customer_lifetime_value