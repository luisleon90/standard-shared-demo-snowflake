--{{get_latest_date()}}

{{
    config(
        materialized='incremental'
    )
}}

SELECT 
* ,
{{get_latest_date()}} as run_date

FROM {{ ref('fct_orders') }} 

{% if is_incremental() %}

    where order_date > {{get_latest_date()}}

{% endif %}