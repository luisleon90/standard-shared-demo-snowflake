{{
    config(
        materialized='incremental',
        unique_key ='customer_key'
    )
}}


with customer_sales as (
    select
        c.customer_key,
        sum(o.net_item_sales_amount) as total_sales_amount,
        datediff('day', min(o.order_date), current_date) as lifetime_duration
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
    total_sales_amount,
    lifetime_duration,
    case
        when total_sales_amount > 1000 and lifetime_duration > 365 then 'high_value_long_term'
        when total_sales_amount > 1000 then 'high_value'
        when lifetime_duration > 365 then 'long_term'
        else 'standard'
    end as customer_segment
from
    customer_sales