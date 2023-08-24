{% snapshot dim_customers_snapshot %}
    {{
        config(
            unique_key='customer_key',
            check_cols='all',
            strategy='check'
        )
    }}

    select * from {{ ref('dim_customers') }}
 {% endsnapshot %}