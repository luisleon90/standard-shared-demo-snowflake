{% snapshot dim_customers_snapshot %}
    {{
        config(
            target_schema='snapshots',
            unique_key='CUSTOMER_KEY',
            strategy='check',
            check_cols = 'all'
        )
    }}

    select * from {{ ref('dim_customers') }}
 {% endsnapshot %}