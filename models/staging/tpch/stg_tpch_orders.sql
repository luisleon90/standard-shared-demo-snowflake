
with source as (

    select * from {{ source('tpch_now', 'orders') }}

),

rename as (

    select
    
        o_orderkey as order_key,
        o_custkey as customer_key,
        o_orderstatus as status_code,
        o_totalprice*0.95 as total_price, -- added new price adjustement
        o_orderdate as order_date,
        o_ordertime as order_time,
        o_orderpriority as priority_code,
        o_clerk as clerk_name,
        o_shippriority as ship_priority,
        o_comment as comment,
        case o_orderstatus when 'O' THEN 'Completed' WHEN 'F' then 'Returned' when 'P' then 'Pending' END as status_description -- added new price adjustement

    from source

)

select * from rename
