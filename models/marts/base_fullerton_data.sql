{{
    config(
        materialized='incremental'
    )
}}

select * from {{ ref('stg_fullerton_data') }}


{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    WHERE date(LOAD_TIMESTAMP) = '{{ get_max_date(this,"LOAD_TIMESTAMP")}}'
{% endif %}
