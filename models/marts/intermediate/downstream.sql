{{
    config(
        materialized='table'
    )
}}

Select * from {{ ref('net_new_model') }}