{# 
    generates model sql from a json column 
    inputs: a source() or ref(), and the column containing json data
    output: a sql select statement for a dbt model
#}
{% macro json_to_model_sql( source_or_model, json_column ) %}
    {% set columns = generate_column_names( source_or_model, json_column ) %}

    select 
    {% for column in columns %}
        {{ json_column }}:{{ column.COLUMN_NAME }} as "{{ column.COLUMN_NAME }}"
        {%- if not loop.last -%},{%- endif -%}
    {% endfor %}
    from
    {{ source_or_model }}
{% endmacro %}

{# 
    generates a list of columns names from a json column 

    optional: 
        row_limit argument to reduce row count on potentially very large tables
        there is a potential to mean some json column keys are missed 
        but this is the reality of parsing semi-structured data
#}
{% macro generate_column_names(source_or_model, json_column, row_limit = 10000) %}

{# query to flatten json and extract the unique keys #}
{% set json_parse_query %}

select distinct
json_data.key as COLUMN_NAME
from (  
    select * from 
    {{ source_or_model }}
    limit {{ row_limit }}
) json_table,
lateral flatten( input => json_table.{{ json_column }} ) json_data
{% endset %}

{% set results = run_query(json_parse_query) %}
{% if execute %}
    {% set res_list = results.rows %}
{% else %}
    {% set res_list = [] %}
{% endif %}

{{ return(res_list) }}

{% endmacro %}




{# 
    generates model sql from a json column 
    inputs: a source() or ref(), and the column containing json data
    output: a sql select statement for a dbt model
#}
{% macro json_to_model_sql_types( source_or_model, json_column ) %}
    {% set columns = generate_column_name_with_types( source_or_model, json_column ) %}

    {% set col_type="VARCHAR" %}

    select 
    {% for column in columns %}
        {%- if column.TYPE == "NULL_VALUE" -%}
            {%- set col_type = "VARCHAR" -%}
        {%- else -%}
            {%- set col_type = column.TYPE -%}
        {% endif %}
        {{ json_column }}:{{ column.COLUMN_NAME }}::{{ col_type }} as "{{ column.COLUMN_NAME }}"
        {%- if not loop.last -%},{%- endif -%}
    {% endfor %}
    from
    {{ source_or_model }}
{% endmacro %}

{# 
    generates a list of columns names from a json column 

    optional: 
        row_limit argument to reduce row count on potentially very large tables
        there is a potential to mean some json column keys are missed 
        but this is the reality of parsing semi-structured data
#}
{% macro generate_column_name_with_types(source_or_model, json_column, row_limit = 10000) %}

{# query to flatten json and extract the unique keys #}
{% set json_parse_query %}

select distinct
    json_data.key as COLUMN_NAME,
    typeof(json_data.value) as TYPE
from (  
    select * from 
    {{ source_or_model }}
    limit {{ row_limit }}
) json_table,
lateral flatten( input => json_table.{{ json_column }} ) json_data
{% endset %}

{% set results = run_query(json_parse_query) %}
{% if execute %}
    {% set res_list = results.rows %}
{% else %}
    {% set res_list = [] %}
{% endif %}

{{ return(res_list) }}

{% endmacro %}