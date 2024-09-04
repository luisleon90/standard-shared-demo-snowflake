{{
    config(
        materialized='table'
    )
}}

{% set year=2024 %}

with source as (

    select * from {{ source('tpch', 'customer') }}

),final as (

    select
    
        c_custkey as customer_key,
        c_name as name,
        c_address as address, 
        c_nationkey as nation_key,
        {{year}} as year

    from source

    where year = {{year}}

)

select * from final

