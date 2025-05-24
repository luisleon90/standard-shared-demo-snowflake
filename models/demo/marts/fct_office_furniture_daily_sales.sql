{{
    config(
        materialized='incremental',
        unique_key='date_day',
        on_schema_change='sync_all_columns',
        docs={'node_color': 'red'}
    )
}}

with order_details as (
    select * from {{ ref('int_office_furniture__order_details') }}
),

daily_aggregates as (
    select
        order_date as date_day,

        -- Order metrics
        count(*) as total_orders,
        count(case when is_completed_order then 1 end) as completed_orders,
        count(case when order_status = 'processing' then 1 end) as processing_orders,
        count(case when order_status = 'shipped' then 1 end) as shipped_orders,

        -- Revenue metrics
        sum(total_amount) as total_revenue,
        sum(completed_revenue) as completed_revenue,
        sum(pipeline_revenue) as pipeline_revenue,
        avg(total_amount) as avg_order_value,

        -- Quantity metrics
        sum(quantity) as total_quantity_sold,
        avg(quantity) as avg_quantity_per_order,

        -- Product category breakdown
        sum(case when category = 'Desks' then completed_revenue else 0 end) as desks_revenue,
        sum(case when category = 'Chairs' then completed_revenue else 0 end) as chairs_revenue,
        sum(case when category = 'Tables' then completed_revenue else 0 end) as tables_revenue,
        sum(case when category = 'Storage' then completed_revenue else 0 end) as storage_revenue,
        sum(case when category = 'Accessories' then completed_revenue else 0 end) as accessories_revenue,

        -- Customer segment breakdown
        sum(case when customer_segment = 'Enterprise' then completed_revenue else 0 end) as enterprise_revenue,
        sum(case when customer_segment = 'Mid-Market' then completed_revenue else 0 end) as mid_market_revenue,
        sum(case when customer_segment = 'Small Business' then completed_revenue else 0 end) as small_business_revenue,

        -- Regional breakdown
        sum(case when region = 'West' then completed_revenue else 0 end) as west_revenue,
        sum(case when region = 'Northeast' then completed_revenue else 0 end) as northeast_revenue,
        sum(case when region = 'Southeast' then completed_revenue else 0 end) as southeast_revenue,
        sum(case when region = 'Midwest' then completed_revenue else 0 end) as midwest_revenue,
        sum(case when region = 'Southwest' then completed_revenue else 0 end) as southwest_revenue,

        -- Discount analysis
        count(case when has_discount then 1 end) as orders_with_discount,
        sum(case when has_discount then discount_amount else 0 end) as total_discount_amount,

        -- Unique counts
        count(distinct customer_id) as unique_customers,
        count(distinct product_id) as unique_products,
        count(distinct supplier) as unique_suppliers,

        current_timestamp as last_updated

    from order_details

    {% if is_incremental() %}
        -- This filter will only be applied on an incremental run
        -- (uses >= to include records whose order_date occurred since the last run of this model)
        where order_date >= (select coalesce(max(date_day), '1900-01-01') from {{ this }})
    {% endif %}

    group by order_date
)

select * from daily_aggregates