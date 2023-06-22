{% macro env_limits(test=5000, ci=1000) %}

  {%- if env_var('DBT_ENVIRONMENT_NAME', 'dev') == 'ci' -%}

    limit {{ ci }}
  
  {%- endif -%}
    {%- if env_var('DBT_ENVIRONMENT_NAME', 'dev') == 'test' -%}

    limit {{ test }}
  
  {%- endif -%}

{% endmacro %}