{% macro standardize_height(height_column, from_unit) %}
    {% if from_unit == 'cm' %}
        ({{ height_column }} / 2.54) AS height_in  -- Convert cm to inches
    {% elif from_unit == 'm' %}
        ({{ height_column }} * 39.3701) AS height_in  -- Convert meters to inches
    {% elif from_unit == 'ft' %}
        ({{ height_column }} * 12) AS height_in  -- Convert meters to inches\
    {% elif from_unit == 'in' %}
        {{ height_column }} AS height_in  -- Already in inches
    {% else %}
        {{ exceptions.raise_compiler_error("Invalid height unit: " ~ from_unit ~ ". Expected 'cm', 'm', or 'in'.") }}
    {% endif %}
{% endmacro %}

{% macro standardize_weight(weight_column, from_unit) %}
    {% if from_unit == 'kg' %}
        ({{ weight_column }} * 2.20462) AS weight_lbs  -- Convert kg to pounds
    {% elif from_unit == 'stone' %}
        ({{ weight_column }} * 14) AS weight_lbs  -- Convert stone to pounds
    {% elif from_unit == 'lbs' %}
        {{ weight_column }} AS weight_lbs  -- Already in pounds
    {% else %}
        {{ exceptions.raise_compiler_error("Invalid weight unit: " ~ from_unit ~ ". Expected 'kg', 'stone', or 'lbs'.") }}
    {% endif %}
{% endmacro %}

{% macro extract_year(date_column, format) %}
    {% if format == 'MM/DD/YYYY' %}
        EXTRACT(YEAR FROM TO_DATE({{ date_column }}, 'MM/DD/YYYY' )) AS birth_year 
    {% elif format == 'DD-MM-YYYY' %}
        EXTRACT(YEAR FROM TO_DATE({{ date_column }}, 'DD-MM-YYYY'))  AS birth_year  
    {% elif format == 'YYYY-DD-MM' %}
        EXTRACT(YEAR FROM {{ date_column }}) AS birth_year  
    {% elif format == 'MM-DD-YYYY' %}
        EXTRACT(YEAR FROM TO_DATE({{ date_column }}, 'MM-DD-YYYY')) AS birth_year  
    {% else %}
        {{ exceptions.raise_compiler_error("Invalid date format: " ~ format ~ ". Expected 'MM/DD/YYYY' or 'DD-MM-YYYY or 'YYYY-DD-MM' .") }}
    {% endif %}
{% endmacro %}
