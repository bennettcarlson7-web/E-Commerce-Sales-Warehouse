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
