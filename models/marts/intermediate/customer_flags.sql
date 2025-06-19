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

customer_lifetime as (
    select
        customer.customer_key,
        coalesce(sum(orders.total_price), 0) as lifetime_value
    from customer
    left join orders
        on customer.customer_key = orders.customer_key
    group by customer.customer_key
),

final as (
    select
        customer_key,
        lifetime_value,
        case when lifetime_value > 3000000 then 'Y' else 'N' end as is_high_value,
        case when lifetime_value between 1000000 and 2999999 then 'Y' else 'N' end as is_mid_value,
        case when lifetime_value between 0 and 999999 then 'Y' else 'N' end as is_low_value
    from customer_lifetime
)

select * from final
