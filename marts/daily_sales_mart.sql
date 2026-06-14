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
