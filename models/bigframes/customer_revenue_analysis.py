import bigframes.pandas as bpd

def model(dbt, session):
    """
    Core Customer Revenue Analysis using BigFrames
    
    Creates basic customer revenue metrics that will be enhanced by downstream SQL models.
    """
    
    # Configure BigFrames submission method
    dbt.config(
        submission_method="bigframes"
    )
    
    # Import BigFrames
    
    # Load tables using dbt.ref()
    dim_customers = dbt.ref("dim_customers")
    fct_orders = dbt.ref("fct_orders")
    
    # Simple join - just get basic customer info
    customer_orders = fct_orders.merge(
        dim_customers[['customer_key', 'name', 'region']], 
        on='customer_key', 
        how='inner'
    )
    
    # Core revenue aggregation
    customer_summary = customer_orders.groupby([
        'customer_key', 'name', 'region'
    ]).agg({
        'net_item_sales_amount': 'sum',
        'order_key': 'count'
    }).reset_index()
    
    # Simple column names
    customer_summary = customer_summary.rename(columns={
        'net_item_sales_amount': 'total_revenue',
        'order_key': 'total_orders'
    })
    
    # Basic calculation
    customer_summary['average_order_value'] = (
        customer_summary['total_revenue'] / customer_summary['total_orders']
    )
    
    # Two simple flags
    median_revenue = customer_summary['total_revenue'].median()
    customer_summary['above_median_revenue'] = (
        customer_summary['total_revenue'] > median_revenue
    )
    
    customer_summary['single_order'] = (
        customer_summary['total_orders'] == 1
    )
    
    # Return sorted results
    return customer_summary.sort_values('total_revenue', ascending=False) 