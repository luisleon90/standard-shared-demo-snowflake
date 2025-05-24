{{
  config(
    materialized='table',
    docs={'node_color': 'lightgreen'}
  )
}}

with products as (
    select * from {{ ref('stg_office_furniture__products') }}
),

product_stats as (
    select
        product_id,
        count(*) as total_orders,
        sum(completed_revenue) as total_revenue,
        sum(quantity) as total_quantity_sold,
        avg(total_amount) as avg_order_value
    from {{ ref('int_office_furniture__order_details') }}
    where is_completed_order = true
    group by product_id
),

final as (
    select
        p.product_id,
        p.product_name,
        p.category,
        p.subcategory,
        p.price,
        p.supplier,
        p.product_created_date,
        p.price_tier,

        -- Add performance metrics
        coalesce(ps.total_orders, 0) as total_orders,
        coalesce(ps.total_revenue, 0) as total_revenue,
        coalesce(ps.total_quantity_sold, 0) as total_quantity_sold,
        coalesce(ps.avg_order_value, 0) as avg_order_value,

        -- Product performance categorization
        case
            when coalesce(ps.total_revenue, 0) > 1000 then 'High Performer'
            when coalesce(ps.total_revenue, 0) > 500 then 'Medium Performer'
            when coalesce(ps.total_revenue, 0) > 0 then 'Low Performer'
            else 'No Sales'
        end as performance_category,

        current_timestamp as last_updated

    from products p
    left join product_stats ps on p.product_id = ps.product_id
)

select * from final