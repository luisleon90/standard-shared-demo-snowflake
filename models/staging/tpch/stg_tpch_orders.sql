
with source as (

    select * from {{ source('tpch_now', 'orders') }}

),

rename as (

    select
    
        o_orderkey as order_key,
        o_custkey as customer_key,
        o_orderstatus as status_code,
        o_totalprice * 2 as total_price,
        o_orderdate as order_date,
        o_orderpriority as   priority_code,
        o_clerk as clerk_name,
        'hi_fabric' as fabric, --this shows the source it came from
        o_shippriority as ship_priority,
        o_comment as comment

    from source

)

select * from rename
