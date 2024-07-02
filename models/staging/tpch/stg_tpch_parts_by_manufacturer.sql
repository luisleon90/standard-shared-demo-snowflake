{{
    config(
        materialized='table'
    )
}}

select
    manufacturer,
    count(part_key) as count
from {{ ref('stg_tpch_parts') }}
group by 1
