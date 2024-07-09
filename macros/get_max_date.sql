{% macro get_max_date() %}


{% set payment_methods_query %}
select distinct order_date from {{ ref('fct_orders') }}
order by 1
Limit 1
{% endset %}
{% if execute %}
    {% set results = run_query(payment_methods_query) %}
    {% set results_list = results.columns[0].values() %}
    {% set date_value = results_list[0] %}
    {% set formatted_date = date_value.strftime('%Y-%m-%d') %}
    {% do return(formatted_date) %}
    {{ log(results_list, info=True) }}
    -- {% do return(results_list) %}
{% endif %}


    
{% endmacro %}