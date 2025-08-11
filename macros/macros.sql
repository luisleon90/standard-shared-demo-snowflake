{% macro money_conversion(column) -%}
    {{ column }}::decimal(20, 3) as {{ column }}
{%- endmacro %}

{% macro pivot_payment_method(payment_methods) %}
    {% for method in payment_methods %}
        CASE WHEN status = 'completed' AND payment_method = '{{ method }}' THEN amount ELSE 0 END AS {{ method }}_amount{% if not loop.last %},{% endif %}
    {% endfor %}
{% endmacro %}