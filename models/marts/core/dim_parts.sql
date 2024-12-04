{{
  config(
    materialized = "table",
  )
}}

with part as (

    select * from {{ref('stg_tpch_parts')}}

),

final as (
    select 
        part_key,
        manufacturer,
        name,
        brand,
        'type' as part_type,
        size,
        container,
        retail_price
    from
        part
)
select *
from final  
