{{
    config(
        materialized='table'
    )
}}

with customer_lifetime_value as (
    select
        customer_key,
        sum(net_item_sales_amount) as lifetime_value
    from {{ ref('fct_orders') }}
    group by customer_key
),

customer_tiers as (
    select
        customer_key,
        lifetime_value,
        case 
            when lifetime_value <= 200000 then 'tier1'
            when lifetime_value > 2000000 then 'tier2'
            when lifetime_value between 1000000 and 1999999 then 'tier3'
            when lifetime_value between 0 and 999999 then 'tier4' 
        end as tier_name
    from customer_lifetime_value
)

select * from customer_tiers
order by lifetime_value desc