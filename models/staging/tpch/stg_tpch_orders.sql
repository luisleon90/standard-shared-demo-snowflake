
with source as (

    select * from {{ source('tpch_now', 'orders') }}

),

renames as (

    select
    
        o_orderpriority as priority_code,
        o_clerk as clerk_name,
        o_shippriority as ship_priority,
        o_comment as comment

    from source

)

select * from renames