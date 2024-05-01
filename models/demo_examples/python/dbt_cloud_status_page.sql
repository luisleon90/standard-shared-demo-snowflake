with raw as (
    select parse_json(status_history_json) as status_history_json
    from {{ ref('external_access_demo') }}
)

select
    value:name::string as component,
    value:status::string as status,
    value:updated_at::string as updated_at
from raw,
    lateral flatten(input => raw.status_history_json:components)
where value:group::boolean
order by updated_at desc
