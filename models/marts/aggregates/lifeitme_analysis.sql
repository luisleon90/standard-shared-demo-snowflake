{{
    config(
        materialized='table'
    )
}}

with customer_orders as (
    select
        o.customer_key,
        o.order_date,
        o.net_item_sales_amount
    from
        {{ ref('fct_orders') }} as o
        inner join
            {{ ref('dim_customers') }} as c
            on
                o.customer_key = c.customer_key
),

customer_lifetime as (
    select
        customer_key,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        datediff('day', min(order_date), max(order_date))
            as customer_lifetime_duration
    from
        customer_orders
    group by
        1
)

select
    co.customer_key,
    co.net_item_sales_amount,
    case
        when cl.customer_lifetime_duration < 30 then 'new'
        when cl.customer_lifetime_duration between 30 and 365 then 'established'
        else 'loyal'
    end as customer_segment
from
    customer_orders as co
    inner join
        customer_lifetime as cl
        on
            co.customer_key = cl.customer_key
