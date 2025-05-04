{{
    config(
        materialized='table',
        labels={'contains_pii': 'no'},
    )
}}

with customer as (
    select * from {{ ref('stg_tpch_customers') }}
),

orders as (
    select * from {{ ref('stg_tpch_orders') }}
),
final as (
    select
        customer.customer_key,
        sum(orders.total_price) as lifetime_value,
        case 
            when sum(orders.total_price) <= 200000 then 'tier1'
            when sum(orders.total_price) > 2000000 then 'tier2'
            when sum(orders.total_price) between 1000000 and 1999999 then 'tier3'
            when sum(orders.total_price) between 0 and 999999 then 'tier4' 
        end as tier_name
    from customer
        inner join orders
            on customer.customer_key = orders.customer_key
    group by 1
)

select * from final