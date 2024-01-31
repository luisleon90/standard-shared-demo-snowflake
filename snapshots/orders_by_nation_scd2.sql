{% snapshot orders_by_nation_scd2 %}
    {{
        config(
            unique_key='orders_by_nation_sk',
            strategy='check',
            check_cols = 'all'
        )
    }}

    select * from {{ ref('orders_by_nation') }}
 {% endsnapshot %}