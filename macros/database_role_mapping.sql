
{% macro database_role_mapping(relation) %}
    {% set role_mapping = {
        'MARKW_WORKSPACE': 'MARK_WAN_TRANSFORM',
        'database_B': 'role_B',
        'database_C': 'role_C'
    } %}

    {% set database_name=relation.database %}
        {{ log("Database: " ~ relation.database) }}
        {{ log("Role Mapped: " ~role_mapping[database_name], info=True) }}
    {% if relation.database in role_mapping %}
        {{ role_mapping[database_name] }}
    {% else %}
        {{ log("No role mapping found for database: " ~ database_name) }}
        {{ none }}
    {% endif %}
{% endmacro %}
