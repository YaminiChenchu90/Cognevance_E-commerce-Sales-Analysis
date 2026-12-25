USE cognevance_ecommerce;

-- Q6: Filter with WHERE
-- Lists products priced above 5,000, most expensive first.
SELECT product_name, unit_price FROM products WHERE unit_price > 5000 ORDER BY unit_price DESC;

-- Q7: Search with LIKE
-- Finds Hyderabad customers whose name starts with A.
SELECT customer_id, customer_name, city FROM customers
WHERE city = 'Hyderabad' AND customer_name LIKE 'A%' ORDER BY customer_name, customer_id LIMIT 10;

-- Q8: Date range and sorting
-- Shows the 10 latest cancelled or returned orders of 2025.
SELECT order_id, customer_id, order_date, order_status FROM orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-12-31' AND order_status IN ('Cancelled','Returned')
ORDER BY order_date DESC, order_id DESC LIMIT 10;

-- Q9: Aggregate functions
-- COUNT, SUM, AVG, MAX and MIN of payment amounts that were actually paid.
SELECT COUNT(*) AS payments, SUM(amount) AS total_paid, ROUND(AVG(amount),2) AS average_paid,
       MAX(amount) AS largest, MIN(amount) AS smallest
FROM payments WHERE payment_status = 'Paid';
