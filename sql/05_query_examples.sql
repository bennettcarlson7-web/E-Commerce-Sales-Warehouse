\echo '1. Daily Sales Mart'
SELECT *
FROM marts.daily_sales_mart
ORDER BY order_date, product_name, customer_name;

\echo '2. Sales by Product Category'
SELECT *
FROM marts.sales_by_category_mart
ORDER BY total_revenue DESC;

\echo '3. Customer Lifetime Value'
SELECT *
FROM marts.customer_lifetime_value_mart
ORDER BY lifetime_value DESC;

\echo '4. Total Sales by Region'
SELECT *
FROM marts.sales_by_region_mart
ORDER BY total_revenue DESC;

\echo '5. Daily Revenue Summary'
SELECT
    order_date,
    SUM(total_revenue) AS daily_revenue,
    SUM(order_count) AS daily_orders
FROM marts.daily_sales_mart
GROUP BY order_date
ORDER BY order_date;
