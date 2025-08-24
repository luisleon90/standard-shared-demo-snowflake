{% macro dim_fact_common_columns() %}
  , current_timestamp as loaded_at
  , '{{ invocation_id }}'::varchar as run_id
  , some_columns as common_column
{% endmacro %}