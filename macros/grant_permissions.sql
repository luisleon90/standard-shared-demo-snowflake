{% macro grant_permissions(model) %}
    {% set grants = {
        "dev": ["gvr_snflk_edw_transformation_dev"],
        "gvr_dev": ["_gvr_dev_data_mart_scm_global_full", "gvr_snflk_da_developer"],
        "gvr_uat": ["_gvr_uat_data_mart_scm_global_full", "gvr_snflk_da_developer"],
        "gvr_prod": ["_gvr_prod_data_mart_scm_global_full", "gvr_snflk_da_developer"],
        "default": ["transformer", "mpg"]
    } %}
    
    {% if target.name in grants %}
        {% for role in grants[target.name] %}
            GRANT SELECT ON {{ this }} TO ROLE {{ role }};
        {% endfor %}
    {% endif %}
{% endmacro %}
