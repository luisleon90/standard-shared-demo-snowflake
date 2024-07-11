{{
    config(
        materialized='incremental',
        post_hook = "
        delete from {{ this }} using (
            select code, fromdate from {{ ref('stg_fullerton_data') }}
            where load_ts = (select max(load_ts) from {{ ref('stg_fullerton_data') }})
        ) as delete_missing_from_update
        where
        {{ this }}.code = delete_missing_from_update.code
        and
        {{ this }}.fromdate = delete_missing_from_update.fromdate
        and load_ts < (select max(load_ts) from {{ this }})
        "
    )
}}

select * from {{ ref('stg_fullerton_data') }}


{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    WHERE date(LOAD_TS) > (select max(LOAD_TS) from {{ this }})
{% endif %}

