{{
    config(
        materialized='incremental',
        unique_key='h_account_hk'
    )
}}

{{ hub(
    business_keys=['ACCOUNT_ID'], 
    src_ldts='dbt_load_ts',     
    src_source='record_source',     
    source_model=ref('stg_salesforce_accounts')
) }}

{% if is_incremental() %}
-- Incremental load: only insert new business keys
WHERE h_account_hk NOT IN (SELECT h_account_hk FROM {{ this }})
{% endif %}