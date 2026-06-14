# E-Commerce Sales Warehouse

A small PostgreSQL star-schema data warehouse for an e-commerce store.

The project practices:

- Fact tables
- Dimension tables
- Star-schema modeling
- Sample data loading
- Analytics marts
- Data-quality validation queries

## Business questions

This warehouse answers questions such as:

1. Daily sales revenue per product, category, and customer
2. Average order value per customer
3. Total sales by region
4. Customer lifetime value
5. Sales performance by product category

## Architecture

```text
Source/sample orders
        │
        ▼
Dimension tables
  ├── dim_date
  ├── dim_customer
  └── dim_product
        │
        ▼
Fact table
  └── fact_sales
        │
        ▼
Analytics marts
  ├── daily_sales_mart
  ├── sales_by_category_mart
  └── customer_lifetime_value_mart
```

## Project structure

```text
ecommerce_sales_warehouse/
├── README.md
├── docker-compose.yml
├── run_project.sh
├── sql/
│   ├── 01_create_schema.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   ├── 04_create_marts.sql
│   └── 05_query_examples.sql
├── marts/
│   ├── daily_sales_mart.sql
│   ├── sales_by_category_mart.sql
│   └── customer_lifetime_value_mart.sql
├── validation/
│   └── validation_checks.sql
└── docs/
    └── data_model.md
```

## Quick run with Docker

Requirements:

- Docker Desktop
- Docker Compose

Run:

```bash
chmod +x run_project.sh
./run_project.sh
```

This will:

1. Start PostgreSQL
2. Create schemas
3. Create dimension and fact tables
4. Insert sample data
5. Build marts
6. Run validation checks
7. Print example analytics results

## Manual run

Start PostgreSQL:

```bash
docker compose up -d postgres
```

Run scripts:

```bash
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/01_create_schema.sql
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/02_create_tables.sql
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/03_insert_sample_data.sql
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/04_create_marts.sql
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < validation/validation_checks.sql
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/05_query_examples.sql
```

## Database connection

```text
Host: localhost
Port: 5432
Database: ecommerce_warehouse
User: ecommerce_user
Password: ecommerce_password
```

## Star schema

### Fact table

`warehouse.fact_sales`

The fact table stores measurable business events: sales order lines.

Important columns:

- `order_id`
- `order_date`
- `customer_id`
- `product_id`
- `quantity`
- `price`
- `total_amount`

### Dimension tables

`warehouse.dim_date`

Stores calendar attributes for reporting by day, month, quarter, and year.

`warehouse.dim_customer`

Stores customer attributes such as name, email, country, city, and region.

`warehouse.dim_product`

Stores product attributes such as product name, category, brand, and list price.

## Marts

### Daily Sales Mart

Shows sales totals by day, product, category, and customer.

### Sales by Product Category

Shows revenue, orders, units sold, and average order value by category.

### Customer Lifetime Value

Shows total customer spend, order count, total units, first order date, last order date, and average order value.

## Expected sample results

### Total revenue

```text
$1,678.59
```

### Revenue by region

```text
Midwest:   $1,006.19
West:      $289.94
Northeast: $211.48
South:     $170.98
```

### Top category by revenue

```text
Electronics: $1,425.66
```
