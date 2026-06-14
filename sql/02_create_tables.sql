DROP TABLE IF EXISTS warehouse.fact_sales CASCADE;
DROP TABLE IF EXISTS warehouse.dim_product CASCADE;
DROP TABLE IF EXISTS warehouse.dim_customer CASCADE;
DROP TABLE IF EXISTS warehouse.dim_date CASCADE;

CREATE TABLE warehouse.dim_date (
    date_key DATE PRIMARY KEY,
    day INT NOT NULL CHECK (day BETWEEN 1 AND 31),
    month INT NOT NULL CHECK (month BETWEEN 1 AND 12),
    month_name VARCHAR(20) NOT NULL,
    quarter INT NOT NULL CHECK (quarter BETWEEN 1 AND 4),
    year INT NOT NULL
);

CREATE TABLE warehouse.dim_customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    country VARCHAR(80) NOT NULL,
    city VARCHAR(80) NOT NULL,
    region VARCHAR(80) NOT NULL
);

CREATE TABLE warehouse.dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(80) NOT NULL,
    brand VARCHAR(80) NOT NULL,
    list_price NUMERIC(10, 2) NOT NULL CHECK (list_price >= 0)
);

CREATE TABLE warehouse.fact_sales (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL REFERENCES warehouse.dim_date(date_key),
    customer_id INT NOT NULL REFERENCES warehouse.dim_customer(customer_id),
    product_id INT NOT NULL REFERENCES warehouse.dim_product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    total_amount NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * price) STORED,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE INDEX idx_fact_sales_order_date ON warehouse.fact_sales(order_date);
CREATE INDEX idx_fact_sales_customer_id ON warehouse.fact_sales(customer_id);
CREATE INDEX idx_fact_sales_product_id ON warehouse.fact_sales(product_id);
CREATE INDEX idx_dim_product_category ON warehouse.dim_product(category);
CREATE INDEX idx_dim_customer_region ON warehouse.dim_customer(region);
