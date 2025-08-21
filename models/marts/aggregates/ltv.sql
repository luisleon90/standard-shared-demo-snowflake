with customer_lifetime as (
    select 
        customer_key,
        sum(net_item_sales_amount) as total_spent,
        count(distinct order_key) as total_orders,
        datediff('day', min(order_date), max(order_date)) as customer_life_duration
    from {{ ref('fct_orders') }}
    group by customer_key
),

customer_tier as (
    select 
        customer_key,
        case 
            when total_spent <= 200000 then 'tier1'
            when total_spent > 2000000 then 'tier2'
            when total_spent between 1000000 and 1999999 then 'tier3'
            when total_spent between 0 and 999999 then 'tier4' 
        end as tier_name
    from customer_lifetime
)

select 
    cl.customer_key,
    cl.total_spent,
    cl.total_orders,
    cl.customer_life_duration,
    ct.tier_name,
    rank() over (order by cl.total_spent desc) as spending_rank
from 
    customer_lifetime cl
    left join customer_tier ct on cl.customer_key = ct.customer_key
order by 
    cl.total_spent desc