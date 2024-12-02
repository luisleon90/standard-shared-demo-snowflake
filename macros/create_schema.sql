{% macro default__create_schema(relation) -%}
    {{ log("OIOIOI"~relation.database, info=True) }}
    {% if  relation.database != target.database %}
       {% set role=database_role_mapping(relation) %} 
        {{ log("SETTING ROLE "~role, info=True) }}
        {{run_query("USE ROLE "~ role)}}

    {% endif %}

  {%- call statement('create_schema') -%}
    
    CREATE SCHEMA IF NOT EXISTS {{ relation.without_identifier() }};
  {% endcall %}
{% endmacro %}