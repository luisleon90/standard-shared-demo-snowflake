select 
        supplier_key,
        supplier_name,
        supplier_address,
        nation,
        case 
            when region = 'america' then 'usa'
            else region
        end as region,
        phone_number,
        account_balance
from {{ ref('dim_suppliers') }}