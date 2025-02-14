{{
    config(
        materialized = 'view'
    )
}}

with supplier as (

    select * from {{ ref('stg_tpch_suppliers') }}

),
nation as (

    select * from {{ ref('stg_tpch_nations') }}
),
region as (

    select * from {{ ref('stg_tpch_regions') }}

)
select * from supplier 
union 
select * from nation 