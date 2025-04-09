{{
    config(
        materialized='incremental',
        unique_key=['h_account_hk', 'effective_from']
    )
}}

{%- set yaml_metadata -%}
source_model: ref('stg_salesforce_accounts') 
src_pk: h_account_hk        
src_hashdiff:
  columns:                    
    - COMPANY_NAME
    - ACCOUNT_TYPE
    - BILLING_STREET
    - BILLING_CITY
    - BILLING_STATE
    - BILLING_POSTAL_CODE
    - BILLING_COUNTRY
    - PHONE
    - FAX
    - ACCOUNT_NUMBER
    - WEBSITE
    - SIC
    - INDUSTRY
    - ANNUAL_REVENUE
    - NUMBER_OF_EMPLOYEES
    - OWNERSHIP
    - ACCOUNT_DESCRIPTION
    - ACCOUNT_RATING
    - ACCOUNT_SOURCE
    - CUSTOMER_PRIORITY_C
    - SLA_C
    - ACTIVE_C
    - NUMBEROF_LOCATIONS_C
    - UPSELL_OPPORTUNITY_C
  alias: s_account_hashdiff    
src_payload:                 
    - COMPANY_NAME
    - ACCOUNT_TYPE
    - BILLING_STREET
    - BILLING_CITY
    - BILLING_STATE
    - BILLING_POSTAL_CODE
    - BILLING_COUNTRY
    - PHONE
    - FAX
    - ACCOUNT_NUMBER
    - WEBSITE
    - SIC
    - INDUSTRY
    - ANNUAL_REVENUE
    - NUMBER_OF_EMPLOYEES
    - OWNERSHIP
    - ACCOUNT_DESCRIPTION
    - ACCOUNT_RATING
    - ACCOUNT_SOURCE
    - CUSTOMER_PRIORITY_C
    - SLA_C
    - ACTIVE_C
    - NUMBEROF_LOCATIONS_C
    - UPSELL_OPPORTUNITY_C
    - OWNER_ID                
    - PARENT_ID
    - CREATED_DATE            
    - LAST_MODIFIED_DATE
src_eff: dbt_load_ts          
src_ldts: dbt_load_ts         
src_source: record_source     
{%- endset -%}


{% set metadata_dict = fromyaml(yaml_metadata) %}


{{ satellite(
    src_pk=metadata_dict.src_pk,
    src_hashdiff=metadata_dict.src_hashdiff,
    src_payload=metadata_dict.src_payload,
    src_eff=metadata_dict.src_eff,
    src_ldts=metadata_dict.src_ldts,
    src_source=metadata_dict.src_source,
    source_model=metadata_dict.source_model
) }}


{% if is_incremental() %}

WHERE ({{ config.get('unique_key') | join(', ') }}) NOT IN (
         SELECT {{ config.get('unique_key') | join(', ') }}
         FROM {{ this }}
     )
{% endif %}