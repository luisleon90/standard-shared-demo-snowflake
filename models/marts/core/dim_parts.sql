{{
    config(
        materialized = 'incremental',
        unique_key = 'part_key'
    )
}}

with part as (
    select * from {{ ref('stg_tpch_parts') }}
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
        retail_price
    from
        part
    {% if is_incremental() %}
    where updated_at > (select max(updated_at) from {{ this }})
    {% endif %}
)

select *
from final
order by part_key