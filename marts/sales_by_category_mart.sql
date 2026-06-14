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
