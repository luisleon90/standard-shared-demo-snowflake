{{
    config(
        pre_hook='USE ROLE {{database_role_mapping(this)}}',
        sql_header='USE ROLE MARK_WAN_TRANSFORM;',
        database = "MARKW_WORKSPACE",
        schema = 'test'
    )
}}
-- How does this look like in another workflow? What does the Development workflow look like with 1:1 database to role mapping
-- 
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