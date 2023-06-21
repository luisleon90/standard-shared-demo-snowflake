{% snapshot monthly_sales_by_nation_snapshot %}
    {{
        config(
            unique_key='surrogate_key_hash',
            strategy='check',
            check_cols=['surrogate_key_hash'],
            enabled = false
        )
    }}

    select * from {{ ref('monthly_sales_by_nation') }}
    
 {% endsnapshot %}