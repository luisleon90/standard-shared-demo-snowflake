{{
  config(
    materialized='view',
    docs={'node_color': 'lightblue'}
  )
}}

with source_data as (
    select * from {{ ref('office_furniture_orders') }}
),

cleaned as (
    select
        order_id,
        product_id,
        customer_id,
        quantity,
        cast(order_date as timestamp) as order_timestamp,
        date(order_date) as order_date,
        trim(lower(order_status)) as order_status,
        total_amount,

        -- Add derived fields
        total_amount / quantity as unit_price,
        case
            when trim(lower(order_status)) = 'completed' then true
            else false
        end as is_completed_order,

        -- Extract date parts for analysis
        extract(year from order_date) as order_year,
        extract(month from order_date) as order_month,
        extract(day from order_date) as order_day,
        extract(dayofweek from order_date) as order_day_of_week

    from source_data
    where order_id is not null
      and product_id is not null
      and customer_id is not null
      and quantity > 0
      and total_amount > 0
)

select * from cleaned