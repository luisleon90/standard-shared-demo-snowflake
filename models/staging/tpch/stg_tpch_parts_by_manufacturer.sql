{{ config(materialized='table') }}

select
    --p_mfgr as manufacturer,
    null as manufacturer
    count(p_partkey) as partkey_count
from {{ source('tpch', 'part') }}
group by 1