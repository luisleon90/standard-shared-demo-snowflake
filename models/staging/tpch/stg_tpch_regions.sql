with source as (

    select * from {{ source('tpch', 'region') }}

),

renamed as (

    select
        r_name as name,
        'sanlam' as data_source, --this is the database name where this data comes from
        r_comment as comment

    from source

)

select * from renamed