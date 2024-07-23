{{
    config(
        materialized = 'table'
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
        type,
        -- size,
        '1' size,
        container,
        retail_price
    from
        part
)
select *
from final
where manufacturer = 'Manufacturer#1'  
order by part_key