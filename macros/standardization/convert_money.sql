{% macro money(col) -%}
ROUND({{ col }}, 3)
{%- endmacro %}



