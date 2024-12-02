{{
    config(
        sql_header = "USE ROLE {{ database_role_mapping(this) }};",
        database = "MARKW_WORKSPACE",
        schema = 'test'
    )
}}


with 
source as (

    select * from {{ source('paypay', 'customer') }}

),

renamed as (

    select
        c_custkey,
        c_name,
        c_address,
        c_nationkey,
        c_phone,
        c_acctbal,
        c_mktsegment,
        c_comment

    from source

)

select * from renamed


-- materialized='table_role',
--         role='MARK_WAN_TRANSFORM',