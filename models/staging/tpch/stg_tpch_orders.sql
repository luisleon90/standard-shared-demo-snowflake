
with source as (

    select * from {{ source('tpch', 'orders') }}

),

rename as (

    select
    
    
        o_comment as comment

    from source

)

select * from rename
