DROP VIEW IF EXISTS marts.daily_sales_mart;
DROP VIEW IF EXISTS marts.sales_by_category_mart;
DROP VIEW IF EXISTS marts.customer_lifetime_value_mart;
DROP VIEW IF EXISTS marts.sales_by_region_mart;

CREATE VIEW marts.daily_sales_mart AS
SELECT
    d.date_key AS order_date,
    d.day,
    d.month,
    d.month_name,
    d.quarter,
    d.year,
    p.product_id,
    p.product_name,
    p.category,
    c.customer_id,
    c.customer_name,
    c.region,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.total_amount), 2) AS total_revenue,
    ROUND(AVG(f.total_amount), 2) AS avg_order_value
FROM warehouse.fact_sales f
JOIN warehouse.dim_date d
    ON f.order_date = d.date_key
JOIN warehouse.dim_product p
    ON f.product_id = p.product_id
JOIN warehouse.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY
    d.date_key,
    d.day,
    d.month,
    d.month_name,
    d.quarter,
    d.year,
    p.product_id,
    p.product_name,
    p.category,
    c.customer_id,
    c.customer_name,
    c.region;

CREATE VIEW marts.sales_by_category_mart AS
SELECT
    p.category,
    COUNT(DISTINCT f.order_id) AS order_count,
    COUNT(DISTINCT f.customer_id) AS customer_count,
    SUM(f.quantity) AS total_units_sold,
    ROUND(SUM(f.total_amount), 2) AS total_revenue,
    ROUND(AVG(f.total_amount), 2) AS avg_order_value
FROM warehouse.fact_sales f
JOIN warehouse.dim_product p
    ON f.product_id = p.product_id
GROUP BY p.category;

CREATE VIEW marts.customer_lifetime_value_mart AS
SELECT
    c.customer_id,
    c.customer_name,
    c.email,
    c.country,
    c.city,
    c.region,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.quantity) AS total_units_purchased,
    ROUND(SUM(f.total_amount), 2) AS lifetime_value,
    ROUND(AVG(f.total_amount), 2) AS avg_order_value,
    MIN(f.order_date) AS first_order_date,
    MAX(f.order_date) AS last_order_date
FROM warehouse.fact_sales f
JOIN warehouse.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.email,
    c.country,
    c.city,
    c.region;

CREATE VIEW marts.sales_by_region_mart AS
SELECT
    c.region,
    COUNT(DISTINCT f.order_id) AS order_count,
    COUNT(DISTINCT f.customer_id) AS customer_count,
    SUM(f.quantity) AS total_units_sold,
    ROUND(SUM(f.total_amount), 2) AS total_revenue,
    ROUND(AVG(f.total_amount), 2) AS avg_order_value
FROM warehouse.fact_sales f
JOIN warehouse.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY c.region;
