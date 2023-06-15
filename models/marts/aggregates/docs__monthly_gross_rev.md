{% docs monthly_gross_rev %}
    <!--
        add '{{ doc("monthly_gross_rev") }}' to yaml description 
    -->
    ## Monthly Gross Revenue
    ### Filtered for Gross Revenue greater than 2 million.

    | Column Name  | Description |
    | ----------- | ----------- |
    | order_month      | Calclated from truncated order date       |
    | gross_revenue   | Sum of gross_item_sales_amount grouped by month        |
    | monthly_active_user | Count of distinct customer keys per month |
{% enddocs %}
