{{
    config(
        materialized = 'table',
        tags=['finance', 'sales']
    )
}}

with orders as (
    select
        order_key,
        order_date,
        customer_key,
        status_code,
        priority_code,
        clerk_name,
        ship_priority
    from {{ ref('stg_tpch_orders') }}
),

order_items as (
    select
        order_key,
        gross_item_sales_amount,
        net_item_sales_amount,
        quantity,
        is_return
    from {{ ref('order_items') }}
),

order_sales_aggregates as (
    select
        order_key,
        sum(gross_item_sales_amount) as total_gross_sales, 
        sum(net_item_sales_amount) as total_net_sales,     
        sum(quantity) as total_quantity,                  
        count_if(is_return = true) as total_returns 
        avg(net_item_sales_amount / nullif(quantity, 0)) as avg_sales_per_item
        sum(net_item_sales_amount) / nullif(sum(quantity), 0) as avg_sales_per_item
    from order_items
    group by
        order_key
),

final as (
    select
        o.order_key,
        o.order_date,
        o.customer_key,
        o.status_code,
        o.priority_code,
        o.clerk_name,
        o.ship_priority,
        s.total_gross_sales,
        s.total_net_sales,
        s.total_quantity,
        s.total_returns,
        s.avg_sales_per_item,
        s.total_returns / nullif(s.total_quantity, 0) as return_rate,
        t.customer_tier

    from
        orders o
        left join order_sales_aggregates s
            on o.order_key = s.order_key
        left join customer_tiers t
            on o.order_key = t.order_key
)

select
    *
from
    final
order by
    order_date