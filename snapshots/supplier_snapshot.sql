{% snapshot suppliers_snapshot %}
    {{
        config(
            unique_key='supplier_key',
            strategy='check',
            check_cols=['supplier_address']        )
    }}

    select * from {{ ref('dim_suppliers') }}
    
 {% endsnapshot %}