with customer_sales as (
    select
        o.customer_key,
        sum(o.net_item_sales_amount) as total_net_item_sales_amount,
        datediff('day', min(o.order_date), max(o.order_date)) as lifetime_duration_days
    from
        {{ ref('fct_orders') }} as o
    group by
        o.customer_key
),

customer_lifetime_analysis as (
    select
        c.customer_key,
        c.customer_name,
        cs.total_net_item_sales_amount,
        cs.lifetime_duration_days,
        case
            when cs.lifetime_duration_days < 30 then 'new'
            when cs.lifetime_duration_days between 30 and 365 then 'established'
            else 'loyal'
        end as customer_segment
    from
        {{ ref('dim_customers') }} as c
    inner join
        customer_sales as cs
    on
        c.customer_key = cs.customer_key
)

select
    *
from
    customer_lifetime_analysis