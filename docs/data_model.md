# E-Commerce Sales Warehouse Data Model

## Grain

The grain of `warehouse.fact_sales` is one sales order line.

Each row represents one product sold to one customer on one order date.

## Star schema

```text
              dim_date
                 │
                 │
 dim_customer ─ fact_sales ─ dim_product
```

## Tables

### warehouse.dim_date

Calendar dimension used for daily, monthly, quarterly, and yearly reporting.

Primary key: `date_key`

### warehouse.dim_customer

Customer dimension used for customer-level and region-level reporting.

Primary key: `customer_id`

### warehouse.dim_product

Product dimension used for product-level, brand-level, and category-level reporting.

Primary key: `product_id`

### warehouse.fact_sales

Sales fact table.

Primary key: `order_id`

Foreign keys:

- `order_date` references `dim_date(date_key)`
- `customer_id` references `dim_customer(customer_id)`
- `product_id` references `dim_product(product_id)`

Measures:

- `quantity`
- `price`
- `total_amount`

## Marts

### marts.daily_sales_mart

Answers:

- Daily sales revenue per product
- Daily sales revenue per category
- Daily sales revenue per customer

### marts.sales_by_category_mart

Answers:

- Total sales by product category
- Units sold by category
- Average order value by category

### marts.customer_lifetime_value_mart

Answers:

- Average order value per customer
- Customer lifetime value
- First and last order dates

### marts.sales_by_region_mart

Answers:

- Total sales by region
- Number of customers by region
- Average order value by region
