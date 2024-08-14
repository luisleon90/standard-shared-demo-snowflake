{% snapshot orders_by_nation_scd2_snapshot %}
    {{
        config(
            unique_key='order_key',
            strategy='check',
            check_cols='all'
        )
    }}

    select * from {{ ref('orders_by_nation') }}
 {% endsnapshot %}