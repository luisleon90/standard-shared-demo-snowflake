select
    variant_col:name as name,
    variant_col:email as email,
    variant_col:gender as gender,
    variant_col:company as company,
    variant_col:favorite_fruit as favorite_fruit
from {{ source('dbt_smcintyre', 'user_profile') }}
