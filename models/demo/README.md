# Office Furniture Demo Pipeline

This demo showcases a complete dbt pipeline for office furniture sales data, demonstrating best practices for data modeling including staging, intermediate, and marts layers with an incremental model.

## 📊 Data Sources

The pipeline uses three seed files containing synthetic office furniture data:

- **office_furniture_products.csv** - Product catalog with 15 different office furniture items
- **office_furniture_orders.csv** - Order transactions with 30 sample orders
- **office_furniture_customers.csv** - Customer information for 30 companies

## 🏗️ Pipeline Architecture

### Staging Layer (`staging/`)
Cleans and standardizes raw data:

- `stg_office_furniture__products` - Standardized product data with price tiers
- `stg_office_furniture__orders` - Cleaned order data with derived fields
- `stg_office_furniture__customers` - Standardized customer data with regions

### Intermediate Layer (`intermediate/`)
Business logic and data enrichment:

- `int_office_furniture__order_details` - Enriched orders joined with products and customers

### Marts Layer (`marts/`)
Business-ready dimensional and fact tables:

- `dim_office_furniture_products` - Product dimension with performance metrics
- `dim_office_furniture_customers` - Customer dimension with lifetime value
- `fct_office_furniture_daily_sales` - **Incremental fact table** with daily aggregations

## 🔄 Incremental Model

The `fct_office_furniture_daily_sales` model demonstrates incremental materialization:

- **Materialization**: `incremental`
- **Unique Key**: `date_day`
- **Strategy**: Updates existing records and appends new ones
- **Schema Changes**: `sync_all_columns` for automatic schema evolution

### Key Features:
- Daily sales aggregations by date
- Product category breakdowns
- Customer segment analysis
- Regional performance metrics
- Discount analysis
- Automatic incremental updates using `is_incremental()` macro

## 🚀 Running the Pipeline

1. **Seed the data**:
   ```bash
   dbt seed --select office_furniture_products office_furniture_orders office_furniture_customers
   ```

2. **Run the full pipeline**:
   ```bash
   dbt run --select models/demo
   ```

3. **Run tests**:
   ```bash
   dbt test --select models/demo
   ```

4. **Incremental updates**:
   ```bash
   # Regular incremental run
   dbt run --select fct_office_furniture_daily_sales

   # Full refresh when needed
   dbt run --select fct_office_furniture_daily_sales --full-refresh
   ```

## 📈 Business Insights

The pipeline enables analysis of:

- Daily sales performance and trends
- Product category performance
- Customer segmentation and lifetime value
- Regional sales distribution
- Discount effectiveness
- Order fulfillment patterns

## 🧪 Testing

Includes comprehensive tests for:
- Unique and not-null constraints
- Data quality validations
- Referential integrity
- Business logic validation

## 🎯 Learning Objectives

This demo illustrates:

1. **Layered architecture** - Staging → Intermediate → Marts
2. **Incremental modeling** - Efficient processing of time-series data
3. **Data quality** - Testing and validation
4. **Documentation** - Schema definitions and descriptions
5. **Business logic** - Derived metrics and categorizations