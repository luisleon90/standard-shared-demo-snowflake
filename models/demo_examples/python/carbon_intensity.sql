{{
    config(
        materialized='incremental',
        unique_key='dbt_invocation_id'
    )
}}

with raw as (
    select parse_json(carbon_intensity) as carbon_intensity_json
    from {{ ref('external_access_demo') }}
)

SELECT 
    '{{ invocation_id }}' as dbt_invocation_id,
    value:from::TIMESTAMP_NTZ AS start_time,
    value:to::TIMESTAMP_NTZ AS end_time,
    value:intensity.actual::NUMBER AS actual_intensity,
    value:intensity.forecast::NUMBER AS forecast_intensity,
    value:intensity.index::STRING AS intensity_index
FROM raw,
LATERAL FLATTEN(input => raw.carbon_intensity_json:data) AS value
