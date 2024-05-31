{{ config(materialized='table') }}

with source as (
    select * from {{ source('tpch', 'part') }}
),

renamed as (
    select
        p_mfgr,
        count(p_partkey)
    from source
    group by p_mfgr
)

select * from renamed
