{{
    config(
        materialized='incremental',
        unique_key='region_key'
    )
}}
    select
        r_name as name,
        r_comment as comment

    from {{ source('tpch', 'region') }}

