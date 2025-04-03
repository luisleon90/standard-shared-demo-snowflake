select
    gender,
    count(*) as gender_count
from
    {{ ref('stg_user_profiles') }}
group by 1