\echo 'Validation 1: Fact row count should be 11'
SELECT COUNT(*) AS fact_sales_row_count
FROM warehouse.fact_sales;

\echo 'Validation 2: Fact table should have no orphan customers'
SELECT COUNT(*) AS orphan_customer_count
FROM warehouse.fact_sales f
LEFT JOIN warehouse.dim_customer c
    ON f.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

\echo 'Validation 3: Fact table should have no orphan products'
SELECT COUNT(*) AS orphan_product_count
FROM warehouse.fact_sales f
LEFT JOIN warehouse.dim_product p
    ON f.product_id = p.product_id
WHERE p.product_id IS NULL;

\echo 'Validation 4: Fact table should have no orphan dates'
SELECT COUNT(*) AS orphan_date_count
FROM warehouse.fact_sales f
LEFT JOIN warehouse.dim_date d
    ON f.order_date = d.date_key
WHERE d.date_key IS NULL;

\echo 'Validation 5: Quantity and price values should be valid'
SELECT COUNT(*) AS invalid_amount_count
FROM warehouse.fact_sales
WHERE quantity <= 0
   OR price < 0
   OR total_amount <> quantity * price;

\echo 'Validation 6: Total fact revenue should equal total mart revenue'
SELECT
    (SELECT ROUND(SUM(total_amount), 2) FROM warehouse.fact_sales) AS fact_revenue,
    (SELECT ROUND(SUM(total_revenue), 2) FROM marts.daily_sales_mart) AS mart_revenue;

\echo 'Validation 7: Expected total revenue should be 1678.59'
SELECT ROUND(SUM(total_amount), 2) AS total_revenue
FROM warehouse.fact_sales;
