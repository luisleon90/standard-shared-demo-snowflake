
with source as (

    select * from {{ source('tpch_now', 'orders') }}

),

rename as (

    select
    
        o_shippriority as ship_priority,
        o_comment as comment

    from source

)

select * from rename