-- 01_schema.sql : creates the database and tables (MySQL 8.0+)
-- WARNING: drops any existing database named cognevance_ecommerce.
DROP DATABASE IF EXISTS cognevance_ecommerce;
CREATE DATABASE cognevance_ecommerce CHARACTER SET utf8mb4;
USE cognevance_ecommerce;

CREATE TABLE categories (
    category_id   INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100)  NOT NULL,
    category_id  INT           NOT NULL,
    unit_price   DECIMAL(10,2) NOT NULL CHECK (unit_price > 0),
    cost_price   DECIMAL(10,2) NOT NULL CHECK (cost_price > 0),
    stock_qty    INT           NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    city          VARCHAR(50)  NOT NULL,
    state         VARCHAR(50)  NOT NULL,
    signup_date   DATE         NOT NULL
);

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT  NOT NULL,
    order_date   DATE NOT NULL,
    order_status ENUM('Delivered','Shipped','Cancelled','Returned') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id      INT           NOT NULL,
    product_id    INT           NOT NULL,
    quantity      INT           NOT NULL CHECK (quantity > 0),
    unit_price    DECIMAL(10,2) NOT NULL CHECK (unit_price > 0),  -- price at time of sale
    discount_pct  DECIMAL(5,2)  NOT NULL DEFAULT 0 CHECK (discount_pct BETWEEN 0 AND 90),
    UNIQUE (order_id, product_id),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id     INT PRIMARY KEY,
    order_id       INT           NOT NULL UNIQUE,
    payment_method ENUM('UPI','Credit Card','Debit Card','Net Banking','Cash on Delivery') NOT NULL,
    payment_status ENUM('Paid','Pending','Refunded','Not Collected') NOT NULL,
    amount         DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);
