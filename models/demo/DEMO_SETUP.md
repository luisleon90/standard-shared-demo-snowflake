# Office Furniture Demo Setup Guide

## 🚀 Quick Start (dbt Cloud)

This demo was created for a dbt Cloud environment. To run the pipeline:

### 1. Seed the Data
Run these commands in the dbt Cloud IDE or via dbt Cloud Jobs:

```sql
-- Seed all office furniture data
dbt seed --select office_furniture_products office_furniture_orders office_furniture_customers
```

### 2. Run the Pipeline
Execute the models in dependency order:

```sql
-- Run the entire demo pipeline
dbt run --select models/demo

-- Or run step by step:
dbt run --select models/demo/staging     # Staging models first
dbt run --select models/demo/intermediate # Then intermediate
dbt run --select models/demo/marts       # Finally marts
```

### 3. Test the Pipeline
```sql
-- Run all tests for the demo
dbt test --select models/demo
```

### 4. Test the Incremental Model
```sql
-- Initial run (builds full table)
dbt run --select fct_office_furniture_daily_sales

-- Subsequent runs (incremental updates)
dbt run --select fct_office_furniture_daily_sales

-- Force full refresh when needed
dbt run --select fct_office_furniture_daily_sales --full-refresh
```

## 🎯 Demo Workflow

### Step 1: Examine the Seed Data
```sql
-- Check the raw data
SELECT * FROM {{ ref('office_furniture_products') }} LIMIT 10;
SELECT * FROM {{ ref('office_furniture_orders') }} LIMIT 10;
SELECT * FROM {{ ref('office_furniture_customers') }} LIMIT 10;
```

### Step 2: Explore Staging Models
```sql
-- Clean and standardized data
SELECT * FROM {{ ref('stg_office_furniture__products') }};
SELECT * FROM {{ ref('stg_office_furniture__orders') }};
SELECT * FROM {{ ref('stg_office_furniture__customers') }};
```

### Step 3: Review Intermediate Model
```sql
-- Enriched order details
SELECT * FROM {{ ref('int_office_furniture__order_details') }}
ORDER BY order_date DESC;
```

### Step 4: Analyze Marts
```sql
-- Product performance
SELECT
    category,
    COUNT(*) as products,
    SUM(total_revenue) as category_revenue,
    AVG(total_revenue) as avg_product_revenue
FROM {{ ref('dim_office_furniture_products') }}
GROUP BY category
ORDER BY category_revenue DESC;

-- Customer segments
SELECT
    customer_value_segment,
    COUNT(*) as customers,
    SUM(total_revenue) as segment_revenue
FROM {{ ref('dim_office_furniture_customers') }}
GROUP BY customer_value_segment
ORDER BY segment_revenue DESC;

-- Daily sales trends (incremental model)
SELECT
    date_day,
    total_orders,
    completed_revenue,
    unique_customers,
    unique_products
FROM {{ ref('fct_office_furniture_daily_sales') }}
ORDER BY date_day;
```

## 🔄 Testing Incremental Behavior

### Simulate New Data
To test the incremental model, you can:

1. **Add new rows to the orders seed file** with dates after the existing data
2. **Re-seed the data**: `dbt seed --select office_furniture_orders --full-refresh`
3. **Run the incremental model**: `dbt run --select fct_office_furniture_daily_sales`
4. **Observe** that only new dates are processed and added

### Simulate Updated Data
1. **Modify existing orders** in the seed file (change order status, amounts, etc.)
2. **Re-seed the data**: `dbt seed --select office_furniture_orders --full-refresh`
3. **Run the incremental model**: `dbt run --select fct_office_furniture_daily_sales`
4. **Observe** that existing dates get updated with new aggregations

## 📊 Expected Results

After running the full pipeline, you should see:

- **Staging Models**: Clean, validated source data
- **Intermediate Model**: 30 enriched order records
- **Product Dimension**: 15 products with performance metrics
- **Customer Dimension**: 30 customers with value segments
- **Daily Sales Fact**: 11 days of aggregated sales data (2024-01-15 to 2024-01-25)

## 🎓 Learning Points

This demo showcases:

1. **Layered Architecture**: Staging → Intermediate → Marts
2. **Incremental Models**: Efficient processing with `is_incremental()` macro
3. **Data Testing**: Comprehensive test coverage
4. **Documentation**: Schema.yml with descriptions and tests
5. **Business Logic**: Derived fields and categorizations
6. **Performance**: Proper materialization strategies

## 🔧 Troubleshooting

If you encounter issues:

1. **Seed issues**: Use `--full-refresh` flag
2. **Model dependencies**: Run in order or use `--select +model_name` for upstreams
3. **Incremental issues**: Use `--full-refresh` to rebuild from scratch
4. **Test failures**: Check data quality and business logic

## 🚀 Next Steps

Try extending the demo:
- Add more sophisticated business logic
- Create additional aggregation levels (weekly, monthly)
- Add macro usage for common calculations
- Implement data quality checks
- Create snapshot models for slowly changing dimensions