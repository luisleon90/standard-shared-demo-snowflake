{% macro get_max_date(model, load_date) %}
    {% set max_date_query %}
    select distinct date({{ load_date }}) from {{ model }}
    order by 1 desc
    limit 1
    {% endset %}
    
    {% if execute %}
        {% set results = run_query(max_date_query) %}
        {% set results_list = results.columns[0].values() %}
        
        {% if results_list | length == 0 %}
            {% do return(none) %}
        {% else %}
            {% set date_value = results_list[0] %}
            {% set formatted_date = date_value.strftime('%Y-%m-%d') %}
            {% do return(formatted_date) %}
            {{ log(results_list, info=True) }}
        {% endif %}
    {% endif %}
{% endmacro %}
