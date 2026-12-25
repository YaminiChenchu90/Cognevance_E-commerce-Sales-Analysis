-- 10_indexes.sql : run once, after the schema and data are loaded.
USE cognevance_ecommerce;

-- Q26: Query plan before indexing
-- EXPLAIN shows how MySQL will search. With no date index it has to scan the whole orders table.
EXPLAIN SELECT order_id, customer_id, order_date FROM orders WHERE order_date BETWEEN '2025-10-01' AND '2025-10-07';

-- Q27: Create indexes
-- Indexes on columns used for date filtering and product/city searches. Primary and foreign keys are already indexed.
CREATE INDEX idx_orders_date    ON orders (order_date);
CREATE INDEX idx_customers_city ON customers (city);
CREATE INDEX idx_products_name  ON products (product_name);
ANALYZE TABLE orders, customers, products;

-- Q28: Query plan after indexing
-- The same query can now use idx_orders_date and examine far fewer rows.
EXPLAIN SELECT order_id, customer_id, order_date FROM orders WHERE order_date BETWEEN '2025-10-01' AND '2025-10-07';
