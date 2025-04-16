with customer_sales as (
    select
        c.customer_key as customer_key,
        sum(o.net_item_sales_amount) as total_net_item_sales_amount,
        datediff('day', min(o.order_date), current_date) as lifetime_duration_days
    from
        {{ ref('fct_orders') }} as o
    inner join
        {{ ref('dim_customers') }} as c
    on
        o.customer_key = c.customer_key
    group by
        1
)

select
    customer_key,
    total_net_item_sales_amount, -- this should be in $
    lifetime_duration_days,
    case
        when lifetime_duration_days < 30 then 'new'
        when lifetime_duration_days between 30 and 365 then 'established'
        else 'loyal'
    end as customer_segment
from
    customer_sales