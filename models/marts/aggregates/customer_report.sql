{{
    config(
        materialized='incremental',
        unique_key='id'
    )
}}
-- this table is a customer report for rfn analysis
select * from {{ ref('dim_customers') }}
