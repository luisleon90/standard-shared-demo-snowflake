{{
    config(
        materialized = 'table',
        tags = ['finance']
    )
}}

with customer_revenue as (
    select 
        customer_key,
        sum(net_item_sales_amount) as total_revenue
    from {{ ref('fct_order_items') }}
    group by customer_key
),

customer_lifetime_value as (
    select 
        customer_key,
        total_revenue as lifetime_value
    from customer_revenue
),

customer_tiers as (
    select 
        customer_key,
        lifetime_value,
        case 
            when lifetime_value <= 1000000 then 'tier1'
            when lifetime_value > 2000000 then 'tier2'
            when lifetime_value between 1000001 and 2000000 then 'tier3'
        end as tier_name
    from customer_lifetime_value
)

select 
    ct.customer_key,
    ct.lifetime_value,
    ct.tier_name
from 
    customer_tiers ct
order by 
    ct.lifetime_value desc