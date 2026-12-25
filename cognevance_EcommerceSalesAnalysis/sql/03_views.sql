USE cognevance_ecommerce;

-- V1: Sales detail view
-- One row per sold item with customer, product and category details. Cancelled and returned orders are left out, so this is the single definition of "revenue" used everywhere. Profit = revenue minus product cost (shipping and tax are not modelled).
CREATE OR REPLACE VIEW vw_sales_detail AS
SELECT o.order_id, o.order_date, c.customer_id, c.customer_name, c.city, c.state,
       p.product_id, p.product_name, cat.category_name, oi.quantity,
       ROUND(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100), 2) AS revenue,
       ROUND(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100) - oi.quantity * p.cost_price, 2) AS profit
FROM orders o
JOIN customers c    ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p     ON p.product_id = oi.product_id
JOIN categories cat ON cat.category_id = p.category_id
WHERE o.order_status IN ('Delivered','Shipped');

-- V2: Monthly sales view
-- Orders, units, revenue and profit for each month.
CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT YEAR(order_date) AS sales_year, MONTH(order_date) AS sales_month,
       COUNT(DISTINCT order_id) AS total_orders, SUM(quantity) AS units_sold,
       SUM(revenue) AS revenue, SUM(profit) AS profit
FROM vw_sales_detail
GROUP BY YEAR(order_date), MONTH(order_date);

-- V3: Customer summary view
-- One row per customer, including customers who never bought (LEFT JOIN keeps them with zero).
CREATE OR REPLACE VIEW vw_customer_summary AS
SELECT c.customer_id, c.customer_name, c.city,
       COUNT(DISTINCT s.order_id) AS total_orders,
       COALESCE(SUM(s.revenue),0) AS lifetime_value,
       MAX(s.order_date) AS last_order_date
FROM customers c
LEFT JOIN vw_sales_detail s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.city;
