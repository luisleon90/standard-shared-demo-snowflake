with customer_lifetime as (
    select
        customer_key,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date)) as lifetime_duration_days
    from
        {{ ref('fct_orders') }}
    group by
        customer_key
),

customer_lifetime_analysis as (
    select
        o.customer_key,
        sum(o.net_item_sales_amount) as total_net_sales,
        cl.first_order_date,
        cl.last_order_date,
        cl.lifetime_duration_days,
        case
            when sum(o.net_item_sales_amount) > 1000 and cl.lifetime_duration_days > 365 then 'high_value_long_term'
            when sum(o.net_item_sales_amount) > 1000 then 'high_value'
            when cl.lifetime_duration_days > 365 then 'long_term'
            else 'standard'
        end as customer_segment
    from
        {{ ref('fct_orders') }} as o
    inner join
        customer_lifetime as cl
    on
        o.customer_key = cl.customer_key
    group by
        o.customer_key,
        cl.first_order_date,
        cl.last_order_date,
        cl.lifetime_duration_days
)

select
    *
from
    customer_lifetime_analysis