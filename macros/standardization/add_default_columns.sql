{%- macro add_default_columns() -%}
    current_timestamp as __loaded_at, 
        'dbt_user' as __loaded_by
{% endmacro %}