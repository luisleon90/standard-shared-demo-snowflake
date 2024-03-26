{% macro get_latest_date() %}

{% set get_latest_date %}
select MAX(value) from {{ ref('table_with_values') }}
{% endset %}

{%- set newest_processed_order = dbt_utils.get_single_value(get_latest_date) -%}
    
{{return(newest_processed_order)}}

{% endmacro %}