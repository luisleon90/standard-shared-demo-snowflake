{{
    config(
        materialized='ephemeral'
    )
}}

Select * from {{ ref('fct_orders') }}