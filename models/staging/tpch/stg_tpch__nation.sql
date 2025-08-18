{{
    config(
        materialized='table',
        transient=false
    )
}}


with 

source as (

    select * from {{ source('tpch', 'nation') }}

),

renamed as (

    select
        n_nationkey as nation_key,
        n_name,
        n_regionkey,
        n_comment

    from source

)

select * from renamed
