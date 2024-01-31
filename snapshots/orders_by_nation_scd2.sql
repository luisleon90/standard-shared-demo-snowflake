{% snapshot orders_by_nation_scd2 %}
    {{
        config(
            unique_key='order_key',
            strategy='check',
            check_cols= 'all'
        )
    }}

    select * from {{ ref('orders_by_nation') }}
 {% endsnapshot %}