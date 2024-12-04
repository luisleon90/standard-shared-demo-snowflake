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
    
    final as (

    select
    
        customer.customer_key,
        coalesce(sum(orders.total_price),0) as lifetime_value,
        case when lifetime_value > 3000000 then 'Y' ELSE 'N' end as is_high_value,
        case when lifetime_value <= 2999999 AND lifetime_value > 1000000 then 'Y' ELSE 'N' end as is_mid_value,
        case when lifetime_value <= 999999 AND lifetime_value > 0 then 'Y' ELSE 'N' end as is_low_value

    from customer
        inner join orders
            on customer.customer_key = orders.customer_key
    group by 1
)

select * from final