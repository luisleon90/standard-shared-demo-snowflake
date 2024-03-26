{{
    config(
        materialized='incremental'
    )
}}

SELECT 
*,
b.average_user_spend
FROM {{ ref('event_table') }} 

LEFT JOIN (
SELECT user_id, avg(spend)

FROM {{ ref('event_table') }}

GROUP BY 1) b
ON user_id

{% if is_incremental() %}

    where order_date > {{get_latest_date()}}

{% endif %}

