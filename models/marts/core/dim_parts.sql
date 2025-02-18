{{
  config(
    materialized = "table",
    table_format="iceberg",
    external_volume="ICEBERGEXVOL",
  )
}}

with part as (

    select * from {{ref('stg_tpch_parts')}}

),

parts_category as (
    select
        part_key,
        manufacturer,
        name,
        brand,
        type,
        size,
        container,
        retail_price,
        case
            when size < 10 then 'Small'
            when size between 10 and 20 then 'Medium'
            else 'Large'
        end as category
    from
        part
),

final as (
    select 
        part_key,
        manufacturer,
        name,
        brand,
        type,
        size,
        container,
        retail_price,
        category
    from
        parts_category
)
select *
from final  
order by part_key