{% macro money(col) -%}
CAST({{ col }} AS decimal(16,3))
{%- endmacro %}


