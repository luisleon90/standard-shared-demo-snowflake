{{
    config(
        materialized='table',
        transient='false'
    )
}}

with source as (

    select * from {{ source('tpch_now', 'orders') }}

),

rename as (

    select
    
        o_orderkey as order_key,
        o_custkey as customer_key,
        o_orderstatus as status_code,
        o_totalprice as total_price,


    from source

)

select * from rename
