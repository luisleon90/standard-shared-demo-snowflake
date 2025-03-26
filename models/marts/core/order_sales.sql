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
        sum(gross_item_sales_amount) as total_gross_sales, -- Total sales before taxes/adjustments
        sum(net_item_sales_amount) as total_net_sales,     -- Total sales after adjustments
        sum(quantity) as total_quantity,                  -- Total number of items sold
        count_if(is_return = true) as total_returns,      -- Total items returned
        sum(net_item_sales_amount) / nullif(sum(quantity), 0) as avg_sales_per_item
    from order_items
    group by
        order_key
),
customer_tiers as (
    select
        order_key,
        case
            when total_gross_sales >= 100000 then 'Platinum'
            when total_gross_sales >= 50000 then 'Gold'
            when total_gross_sales >= 10000 then 'Silver'
            else 'Bronze'
        end as customer_tier
    from order_sales_aggregates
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
        -- Derived KPI: Return rate as a percentage of total items sold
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