{{
  config(
    materialized='table',
    docs={'node_color': 'lightgreen'}
  )
}}

with customers as (
    select * from {{ ref('stg_office_furniture__customers') }}
),

customer_stats as (
    select
        customer_id,
        count(*) as total_orders,
        sum(completed_revenue) as total_revenue,
        sum(quantity) as total_items_purchased,
        avg(total_amount) as avg_order_value,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date
    from {{ ref('int_office_furniture__order_details') }}
    where is_completed_order = true
    group by customer_id
),

final as (
    select
        c.customer_id,
        c.company_name,
        c.contact_person,
        c.email,
        c.city,
        c.state,
        c.customer_segment,
        c.customer_created_date,
        c.company_size,
        c.region,

        -- Add customer metrics
        coalesce(cs.total_orders, 0) as total_orders,
        coalesce(cs.total_revenue, 0) as total_revenue,
        coalesce(cs.total_items_purchased, 0) as total_items_purchased,
        coalesce(cs.avg_order_value, 0) as avg_order_value,
        cs.first_order_date,
        cs.last_order_date,

        -- Customer lifetime value categorization
        case
            when coalesce(cs.total_revenue, 0) > 2000 then 'High Value'
            when coalesce(cs.total_revenue, 0) > 1000 then 'Medium Value'
            when coalesce(cs.total_revenue, 0) > 0 then 'Low Value'
            else 'No Purchases'
        end as customer_value_segment,

        -- Customer recency
        case
            when cs.last_order_date >= current_date - interval '30 days' then 'Active'
            when cs.last_order_date >= current_date - interval '90 days' then 'At Risk'
            when cs.last_order_date is not null then 'Inactive'
            else 'Never Ordered'
        end as customer_status,

        current_timestamp as last_updated

    from customers c
    left join customer_stats cs on c.customer_id = cs.customer_id
)

select * from final