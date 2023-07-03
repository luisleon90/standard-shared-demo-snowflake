{% macro env_limits(test=5000, ci=1000) %}

    {%- if target.name == 'ci' -%}

        limit {{ ci }}
  
    {%- endif -%}
    {%- if target.name == 'test' -%}

        limit {{ test }}
  
    {%- endif -%}

{% endmacro %}
