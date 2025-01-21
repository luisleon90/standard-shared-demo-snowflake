with source as (

    select * from {{ source('tpch', 'region') }}

),

renamed as (

    select
        r_regionkey * 2 as region_key,
        r_name as names,
        r_comment as comment

    from source

)

select * from renamed