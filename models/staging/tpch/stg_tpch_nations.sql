with source as (

    select * from {{ source('tpch', 'nation') }}

),

renamed as (

    select
    
        n_nationkey as nation_key,
        n_name as name2,
        12 as new_num,
        -- n_regionkey as region_key,
        n_comment as comment

    from source

)

select * from renamed
