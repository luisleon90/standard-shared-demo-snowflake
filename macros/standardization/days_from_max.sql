{% macro days_from_max() %}

(select {{datediff("max(o_orderdate)","CURRENT_DATE()","day")}} from {{ source('tpch', 'orders') }})    

{% endmacro %}