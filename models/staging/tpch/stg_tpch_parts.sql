{{
    config(
        materialized='table'
    )
}}


with source as (

    select * from {{ source('tpch', 'part') }}

),

renamed as (

    select
    
        'p_ernesto' as part_ernesto,
        p_name as name,
        p_mfgr as manufacturer,
        p_brand as brand,
        p_type as type,
        p_size as size,
        p_container as container,
        p_retailprice as retail_price,
        p_comment as comment

    from source

)

select * from renamed