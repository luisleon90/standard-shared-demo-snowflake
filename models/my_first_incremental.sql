{{
    config(
        materialized='incremental',
        unique_key='DS'
    )
}}


Select * from {{ ref('fake_data') }}

