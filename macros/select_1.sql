{% macro select1() %}

{{ log('this is my pre hook', info=True) }}
select 1

{% endmacro %}