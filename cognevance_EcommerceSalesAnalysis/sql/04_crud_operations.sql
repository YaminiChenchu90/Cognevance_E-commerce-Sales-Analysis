USE cognevance_ecommerce;
-- Everything here runs inside a transaction and is rolled back, so the sample data stays unchanged.
START TRANSACTION;

-- Q1: INSERT a new customer
-- Adds one row to the customers table.
INSERT INTO customers VALUES (9001, 'Test Customer', 'test.customer@example.com', 'Hyderabad', 'Telangana', '2025-12-31');

-- Q2: UPDATE that customer
-- Changes the city and state. The WHERE clause limits the change to one row.
UPDATE customers SET city = 'Pune', state = 'Maharashtra' WHERE customer_id = 9001;

-- Q3: SELECT to verify the change
-- Reads the row back.
SELECT * FROM customers WHERE customer_id = 9001;

-- Q4: DELETE that customer
-- Removes the test row.
DELETE FROM customers WHERE customer_id = 9001;

-- Q5: Confirm the delete
-- A count of 0 means the row is gone.
SELECT COUNT(*) AS remaining_rows FROM customers WHERE customer_id = 9001;

ROLLBACK;
