{% macro snowflake_send_email(
integration_name,
to_address,
title,
body
) %}

{% set query %}
CALL SYSTEM$SEND_EMAIL(
'{{ integration_name }}',
'{{ to_address }}',
'{{ title }}',
'{{ body }}'
);
{% endset %}

{% do run_query( query ) %}

{% endmacro %}
``` &#8203;:citation[oaicite:0]{index=0}&#8203;