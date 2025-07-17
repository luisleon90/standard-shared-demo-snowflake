select 
    *
    ,case
        when left(status_code,1) = 'F'
            then 'f'
        when order_key is not null
            and oder_date >= 20180101 
            {%- if var('country_code') == 'CZ' -%}
            and status_code != 'F'
            {%- elif var('country_code') == 'SK' -%}
            and status_code != 'F'
            {%- endif -%}
            then 'not_f'
        else 'other'
    end
from {{ ref('fct_orders') }} as c
limit 1
