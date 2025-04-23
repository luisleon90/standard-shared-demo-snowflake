SELECT
        supplier_key,
        supplier_name,
        supplier_address
    FROM {{ ref('dim_suppliers') }}