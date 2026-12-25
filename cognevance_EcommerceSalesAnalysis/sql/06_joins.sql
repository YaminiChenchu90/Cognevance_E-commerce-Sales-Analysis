USE cognevance_ecommerce;

-- Q10: INNER JOIN
-- Combines orders, customers and payments. Only rows that match in all tables are returned.
SELECT o.order_id, o.order_date, c.customer_name, p.payment_method, p.amount
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
INNER JOIN payments p  ON p.order_id = o.order_id
ORDER BY p.amount DESC, o.order_id LIMIT 10;

-- Q11: LEFT JOIN
-- Finds customers who signed up but never placed an order. Unmatched customers have a NULL order_id.
SELECT c.customer_id, c.customer_name, c.city, c.signup_date
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.signup_date, c.customer_id;

-- Q12: RIGHT JOIN
-- Keeps every product (the right-hand table) and shows those that were never ordered.
SELECT p.product_id, p.product_name, p.stock_qty
FROM order_items oi
RIGHT JOIN products p ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;
