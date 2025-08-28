with customer_lifetime as (
    select 
        customer_key,
        sum(net_item_sales_amount) as lifetime_value
    from {{ ref('fct_orders') }}
    group by customer_key
),

customer_tier as (
    select
        customer_key,
        case 
            when lifetime_value <= 200000 then 'tier1'
            when lifetime_value > 2000000 then 'tier2'
            when lifetime_value between 1000000 and 1999999 then 'tier3'
            when lifetime_value between 0 and 999999 then 'tier4' 
        end as tier_name
    from customer_lifetime
)

select 
    fct_orders.customer_key,
    fct_orders.order_key,
    fct_orders.order_date,
    fct_orders.net_item_sales_amount,
    customer_tier.lifetime_value,
    customer_tier.tier_name
from 
    {{ ref('fct_orders') }} as fct_orders
left join customer_tier
    on fct_orders.customer_key = customer_tier.customer_key
order by 
    fct_orders.customer_key, 
    fct_orders.order_date