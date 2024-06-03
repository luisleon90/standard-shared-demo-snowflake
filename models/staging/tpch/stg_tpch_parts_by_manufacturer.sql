{{ config(materialized='table') }}

select
    p_mfgr as manufacturer,
    count(p_partkey) as partkey
from {{ source('tpch', 'part') }}

group by 1
