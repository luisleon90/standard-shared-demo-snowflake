{{
    config(
        materialized='table'
    )
}}

select * from {{ ref('stg_salesforce__contacts') }}

