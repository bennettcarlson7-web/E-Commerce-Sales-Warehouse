INSERT INTO warehouse.dim_date (date_key, day, month, month_name, quarter, year)
VALUES
    ('2026-05-01', 1, 5, 'May', 2, 2026),
    ('2026-05-02', 2, 5, 'May', 2, 2026),
    ('2026-05-03', 3, 5, 'May', 2, 2026),
    ('2026-05-04', 4, 5, 'May', 2, 2026),
    ('2026-05-05', 5, 5, 'May', 2, 2026)
ON CONFLICT (date_key) DO NOTHING;

INSERT INTO warehouse.dim_customer (customer_id, customer_name, email, country, city, region)
VALUES
    (101, 'Alice Johnson', 'alice.johnson@example.com', 'USA', 'Chicago', 'Midwest'),
    (102, 'Brian Smith', 'brian.smith@example.com', 'USA', 'Los Angeles', 'West'),
    (103, 'Carla Davis', 'carla.davis@example.com', 'USA', 'New York', 'Northeast'),
    (104, 'Daniel Lee', 'daniel.lee@example.com', 'USA', 'Austin', 'South'),
    (105, 'Emma Wilson', 'emma.wilson@example.com', 'USA', 'Naperville', 'Midwest')
ON CONFLICT (customer_id) DO NOTHING;

INSERT INTO warehouse.dim_product (product_id, product_name, category, brand, list_price)
VALUES
    (1, 'Wireless Mouse', 'Electronics', 'LogiTechPro', 25.99),
    (2, 'Mechanical Keyboard', 'Electronics', 'KeyMaster', 89.99),
    (3, 'USB-C Cable', 'Accessories', 'CableWorks', 10.50),
    (4, 'Office Chair', 'Furniture', 'ComfortSeat', 170.98),
    (5, 'Laptop Stand', 'Accessories', 'DeskMate', 39.95),
    (6, 'Noise Cancelling Headphones', 'Electronics', 'SoundMax', 199.95)
ON CONFLICT (product_id) DO NOTHING;

INSERT INTO warehouse.fact_sales (order_id, order_date, customer_id, product_id, quantity, price)
VALUES
    (1001, '2026-05-01', 101, 1, 2, 25.99),
    (1002, '2026-05-01', 102, 2, 1, 89.99),
    (1003, '2026-05-02', 103, 3, 3, 10.50),
    (1004, '2026-05-02', 104, 4, 1, 170.98),
    (1005, '2026-05-03', 105, 6, 2, 199.95),
    (1006, '2026-05-03', 101, 5, 1, 39.95),
    (1007, '2026-05-04', 102, 6, 1, 199.95),
    (1008, '2026-05-04', 103, 2, 2, 89.99),
    (1009, '2026-05-05', 105, 1, 4, 25.99),
    (1010, '2026-05-05', 101, 6, 2, 199.95),
    (1011, '2026-05-05', 105, 3, 1, 10.50)
ON CONFLICT (order_id) DO NOTHING;
