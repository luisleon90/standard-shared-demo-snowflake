{% snapshot orders_snapshot %}
    {{
        config(
            unique_key='order_id',
            strategy='timestamp',
            updated_at='modified_at',
            invalidate_hard_deletes=True
        )
    }}

    select * from {{ ref('raw_orders') }}
    
 {% endsnapshot %}