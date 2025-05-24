{{
  config(
    materialized='view',
    docs={'node_color': 'lightblue'}
  )
}}

with source_data as (
    select * from {{ ref('office_furniture_customers') }}
),

cleaned as (
    select
        customer_id,
        trim(company_name) as company_name,
        trim(contact_person) as contact_person,
        trim(lower(email)) as email,
        trim(city) as city,
        trim(upper(state)) as state,
        trim(customer_segment) as customer_segment,
        cast(created_at as date) as customer_created_date,

        -- Add derived fields
        case
            when customer_segment = 'Enterprise' then 'Large'
            when customer_segment = 'Mid-Market' then 'Medium'
            when customer_segment = 'Small Business' then 'Small'
            else 'Unknown'
        end as company_size,

        -- Geographic regions
        case
            when state in ('CA', 'OR', 'WA', 'NV', 'UT') then 'West'
            when state in ('TX', 'AZ', 'CO', 'NM') then 'Southwest'
            when state in ('FL', 'GA', 'NC', 'SC', 'TN', 'VA', 'KY', 'MD') then 'Southeast'
            when state in ('NY', 'MA', 'CT', 'RI', 'VT', 'NH', 'ME') then 'Northeast'
            when state in ('IL', 'IN', 'OH', 'MI', 'WI', 'MN', 'MO') then 'Midwest'
            else 'Other'
        end as region

    from source_data
    where customer_id is not null
      and company_name is not null
)

select * from cleaned