{% macro get_max_date(model,load_date) %}


    {% set max_date_query %}
    select distinct date({{ load_date }}) from {{ model }}
    order by 1 desc
    Limit 1
    {% endset %}
    {% if execute %}
        {% set results = run_query(max_date_query) %}
        {% set results_list = results.columns[0].values() %}
        {% set date_value = results_list[0] %}
        {% set formatted_date = date_value.strftime('%Y-%m-%d') %}
        {% do return(formatted_date) %}
        {{ log(results_list, info=True) }}
        -- {% do return(results_list) %}
    {% endif %}


    
{% endmacro %}