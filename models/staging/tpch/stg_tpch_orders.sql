
with source as (

    select * from {{ source('tpch_now', 'orders') }}

),

rename as (

    select
    
        o_orderkey as order_key,
        o_custkey as customer_key,
        o_orderstatus as status_code,
        case when status_code = 'O' then o_totalprice/2.0 else o_totalprice end  as total_price,
        o_orderdate as order_date,
        o_ordertime as order_time,
        o_orderpriority as priority_code,
        o_clerk as clerk_name,
        o_shippriority as ship_priority,
        o_comment as comment

    from source

)

select * from rename
