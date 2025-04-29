{{
    config(
        materialized='incremental',
        unique_key='customer_key'
    )
}}

with customer_sales as (
    select
        c.customer_key,
        sum(o.net_item_sales_amount) as total_net_item_sales_amount,
        datediff('day', min(o.order_date), current_date) as customer_lifetime_duration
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
    total_net_item_sales_amount,
    customer_lifetime_duration,
    case
        when customer_lifetime_duration < 30 then 'new'
        when customer_lifetime_duration between 30 and 365 then 'established'
        else 'loyal'
    end as customer_segment
from
    customer_sales