
{{
    config(
        materialized='incremental',
        unique_key='p_partkey'
    )
}}

select 
* 

from {{ ref('stg_tpch_parts2') }}