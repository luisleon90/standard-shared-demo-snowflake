{% macro truncate_table_if_exists(relation) %}
    {% if execute %}
        {% if adapter.get_relation(database=relation.database, schema=relation.schema, identifier=relation.name) %}
            {{ log("Truncating table " ~ relation, info=True) }}
            {% do run_query("TRUNCATE TABLE " ~ relation) %}
        {% else %}
            {{ log("Table " ~ relation ~ " does not exist, skipping truncation.", info=True) }}
        {% endif %}
    {% endif %}
{% endmacro %}