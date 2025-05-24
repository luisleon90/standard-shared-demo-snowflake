{{
  config(
    materialized='table',
    docs={'node_color': 'yellow'}
  )
}}

with orders as (
    select * from {{ ref('stg_office_furniture__orders') }}
),

products as (
    select * from {{ ref('stg_office_furniture__products') }}
),

customers as (
    select * from {{ ref('stg_office_furniture__customers') }}
),

order_details as (
    select
        -- Order information
        o.order_id,
        o.order_date,
        o.order_timestamp,
        o.order_status,
        o.quantity,
        o.total_amount,
        o.unit_price,
        o.is_completed_order,
        o.order_year,
        o.order_month,
        o.order_day,
        o.order_day_of_week,

        -- Product information
        p.product_id,
        p.product_name,
        p.category,
        p.subcategory,
        p.price as product_list_price,
        p.supplier,
        p.price_tier,

        -- Customer information
        c.customer_id,
        c.company_name,
        c.contact_person,
        c.city,
        c.state,
        c.customer_segment,
        c.company_size,
        c.region,

        -- Calculated fields
        o.total_amount - (p.price * o.quantity) as discount_amount,
        case
            when o.total_amount < (p.price * o.quantity) then true
            else false
        end as has_discount,

        -- Revenue calculations
        case
            when o.is_completed_order then o.total_amount
            else 0
        end as completed_revenue,

        case
            when o.order_status = 'processing' then o.total_amount
            else 0
        end as pipeline_revenue

    from orders o
    inner join products p on o.product_id = p.product_id
    inner join customers c on o.customer_id = c.customer_id
)

select * from order_details