{% macro generate_dimension_sql(model_name) %}
    {% set metadata = var('models') %}
    {% set columns = metadata[model_name]['columns'] %}
    
    SELECT
        {% for column in columns %}
            {% if column['is_primary_key'] == true %}
                {{ column['name'] }} -- Primary Key
            {% else %}
                {{ column['name'] }}
            {% endif %}
            {% if not loop.last %}, {% endif %}
        {% endfor %}
    FROM {{ ref('raw_customer') }}
{% endmacro %}