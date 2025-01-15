{%- set max_depth = var('max_hierarchy_depth', 10) | int -%}

-- Validate max_depth
{% if max_depth < 2 %}
    {% do exceptions.raise_compiler_error(
        'Variable max_hierarchy_depth must be at least 2.'
    ) %}
{% endif %}

-- Base relationships (level 0)
with base_relationships as (
    select
        mbr_id,
        sys_id,
        is_submtg_mbr
    from {{ ref('int_mbr_sys_map') }}
)

-- Generate iterative CTEs for transitive relationships
{% for i in range(1, max_depth) %}
, cte_{{ i }} as (
    select
        parent.mbr_id,
        child.sys_id,
        parent.is_submtg_mbr
    from cte_{{ i - 1 }} as parent
    inner join {{ ref('int_mbr_sys_map') }} as child
        on parent.sys_id = child.mbr_id
)
{% endfor %}

-- Union all CTEs
, all_relationships as (
    {% for i in range(max_depth) %}
    select * from cte_{{ i }}
    {% if not loop.last %}union all{% endif %}
    {% endfor %}
)

-- Select final results
select *
from all_relationships

