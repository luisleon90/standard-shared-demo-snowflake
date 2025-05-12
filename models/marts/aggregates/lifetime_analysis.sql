with customer_orders as (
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
        coalesce(co.total_net_item_sales_amount, 0) as total_net_item_sales_amount,
        co.lifetime_duration_days
    from
        {{ ref('dim_customers') }} as c
    left join
        customer_orders as co
    on
        c.customer_key = co.customer_key
)

select
    *
from
    customer_lifetime_analysis