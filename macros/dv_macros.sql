-- macros/dv_macros.sql

{% macro hub(business_keys, src_ldts, src_source, source_model) %}
{#
    Generates a Hub table for Data Vault compatible with Fabric SQL Endpoint.
    Args:
        business_keys (list): List of column names making up the business key(s).
        src_ldts (string): Column name for the load date timestamp in the source model.
        src_source (string): Column name or literal for the record source identifier.
        source_model (string): Reference to the source dbt model (e.g., ref('stg_salesforce__account')).
#}

{# Dynamically create hub hash key column name based on the source model name #}
{%- set hub_table_name = source_model.name | replace('stg_salesforce__', '') %}
{%- set hub_pk_name = 'h_' ~ hub_table_name ~ '_hk' %}

{# Prepare business keys for hashing (handle NULLs, trim, uppercase, cast) #}
{%- set bk_casts = [] %}
{%- for bk in business_keys -%}
    {#-- Use CONCAT_WS for safer concatenation that handles NULLs gracefully if available, else fallback --#}
    {#-- For Fabric T-SQL, simple concatenation with || or + might work, but casting helps --#}
    {%- do bk_casts.append("UPPER(TRIM(COALESCE(CAST(" ~ bk ~ " AS VARCHAR(255)), '-1')))") -%}
{%- endfor %}
{#-- Adjust separator if needed, ensure consistent handling --#}
{%- set concat_bk_sql = bk_casts | join(" || '|' || ") %}


WITH SourceData AS (
    SELECT * FROM {{ source_model }}
),

HashedData AS (
    SELECT
        {{ business_keys | join(', ') }},
        {{ src_ldts }},
        {{ src_source }} AS record_source,
        -- Convert binary hash to VARCHAR hexadecimal string (Style 2: no 0x prefix)
        CONVERT(VARCHAR(32), HASHBYTES('MD5', {{ concat_bk_sql }}), 2) AS {{ hub_pk_name }},
        ROW_NUMBER() OVER (
            PARTITION BY {{ business_keys | join(', ') }}
            ORDER BY {{ src_ldts }} ASC
        ) as rn -- Deduplicate source records based on BK and Load Date
    FROM SourceData
    WHERE {{ business_keys[0] }} IS NOT NULL -- Ensure primary BK is not null
)

-- Select the first occurrence of each business key
SELECT
    {{ hub_pk_name }},
    {% for bk in business_keys -%}
    {{ bk }},
    {% endfor -%}
    {{ src_ldts }},
    record_source
FROM HashedData
WHERE rn = 1

{% endmacro %}


{% macro satellite(src_pk, src_hashdiff, src_payload, src_eff, src_ldts, src_source, source_model) %}
{#
    Generates a Satellite table for Data Vault compatible with Fabric SQL Endpoint.
    Args:
        src_pk (string): Column name of the Hub's hash key (Primary Key).
        src_hashdiff (dict): Contains 'columns' (list) for hashdiff calculation and 'alias' (string) for the hashdiff column name.
        src_payload (list): List of column names representing the descriptive attributes to include.
        src_eff (string): Column name for the effective/load date timestamp (used for SCD2 start).
        src_ldts (string): Column name for the load date timestamp (used for tie-breaking).
        src_source (string): Column name or literal for the record source identifier.
        source_model (string): Reference to the source dbt model (e.g., ref('stg_salesforce__account')).
#}

{# Prepare payload columns for hashdiff (handle NULLs, trim, uppercase, cast) #}
{%- set hashdiff_columns = src_hashdiff.columns %}
{%- set hashdiff_alias = src_hashdiff.alias %}
{%- set payload_casts = [] %}
{%- for col in hashdiff_columns -%}
    {%- do payload_casts.append("UPPER(TRIM(COALESCE(CAST(" ~ col ~ " AS VARCHAR(1000)), '-1')))") -%}
{%- endfor %}
{%- set concat_payload_sql = payload_casts | join(" || '|' || ") %}

WITH SourceData AS (
    SELECT * FROM {{ source_model }}
),

HashedData AS (
    SELECT
        {{ src_pk }},
        -- Convert binary hash to VARCHAR hexadecimal string (Style 2: no 0x prefix)
        CONVERT(VARCHAR(32), HASHBYTES('MD5', {{ concat_payload_sql }}), 2) AS {{ hashdiff_alias }},
        {% for col in src_payload -%}
        {{ col }},
        {% endfor -%}
        {{ src_eff }} AS effective_from,
        {{ src_ldts }},
        {{ src_source }} AS record_source,
         -- Deduplicate within the batch for the same PK, keep latest based on ldts
         ROW_NUMBER() OVER (
             PARTITION BY {{ src_pk }}
             ORDER BY {{ src_ldts }} DESC
         ) as rn_per_pk_batch
    FROM SourceData
    WHERE {{ src_pk }} IS NOT NULL
),

ChangesOnly AS (
    -- Simplified SCD2: Select records from the latest batch only.
    -- Assumes source provides delta or current state.
    -- A full implementation would join HashedData with {{ this }} (target table)
    -- and compare hashdiff values to insert only *new* versions.
    SELECT
        {{ src_pk }},
        {{ hashdiff_alias }},
        effective_from,
        {{ src_ldts }},
        record_source,
        {% for col in src_payload -%}
        {{ col }}{% if not loop.last %},{% endif %}
        {% endfor -%}
    FROM HashedData
    WHERE rn_per_pk_batch = 1
)

SELECT * FROM ChangesOnly

{% endmacro %}

{# -- Dispatcher Macros REMOVED/COMMENTED for debugging Fabric type issue --
{% macro hub(business_keys, src_ldts, src_source, source_model) %}
  {{ return(adapter.dispatch('hub', 'dbtvault')(business_keys=business_keys, src_ldts=src_ldts, src_source=src_source, source_model=source_model)) }}
{% endmacro %}

{% macro satellite(src_pk, src_hashdiff, src_payload, src_eff, src_ldts, src_source, source_model) %}
  {{ return(adapter.dispatch('satellite', 'dbtvault')(src_pk=src_pk, src_hashdiff=src_hashdiff, src_payload=src_payload, src_eff=src_eff, src_ldts=src_ldts, src_source=src_source, source_model=source_model)) }}
{% endmacro %}
#}