{{
  config(
    materialized='view',
    docs={'node_color': 'lightblue'}
  )
}}

with source_data as (
    select * from {{ ref('office_furniture_products') }}
),

cleaned as (
    select
        product_id,
        trim(product_name) as product_name,
        trim(category) as category,
        trim(subcategory) as subcategory,
        price,
        trim(supplier) as supplier,
        cast(created_at as date) as product_created_date,

        -- Add derived fields
        case
            when price < 100 then 'Budget'
            when price between 100 and 500 then 'Mid-Range'
            else 'Premium'
        end as price_tier

    from source_data
    where product_id is not null
      and product_name is not null
      and price > 0
)

select * from cleaned