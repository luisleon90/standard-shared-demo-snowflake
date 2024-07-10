select * from {{ ref('dim_parts') }} 
where size=7