{{ config( materialized='table' ) }}

-- add some fake data or refence another table using ref
select 12355 as customer_key, 'Mike' as name
union all
select 67894 as customer_key, 'Lars' as name