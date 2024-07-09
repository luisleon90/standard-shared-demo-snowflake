{{
    config(
        materialized='incremental',
        unique_id = ['code', 'fromdate']
    )
}}

select * from {{ ref('stg_fullerton_data') }}


{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    WHERE date(LOAD_TS) > (select max(LOAD_TS) from {{ this }})
{% endif %}

