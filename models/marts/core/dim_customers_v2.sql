{{
    config(
        materialized = 'view',
        transient=false
    )
}}

with customer as (

    select * from {{ ref('stg_tpch_customers') }}

),
nation as (

    select * from {{ ref('stg_tpch_nations') }}
),
region as (

    select * from {{ ref('stg_tpch_regions') }}

),
customer_flags as (
    select * from {{ ref('customer_flags') }}
),

select * from customer
union 
select * from nation 