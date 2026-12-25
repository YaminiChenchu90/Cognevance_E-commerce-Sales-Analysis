USE cognevance_ecommerce;
DROP PROCEDURE IF EXISTS sp_monthly_report;
DROP PROCEDURE IF EXISTS sp_yearly_report;
DROP PROCEDURE IF EXISTS sp_customer_history;
DROP PROCEDURE IF EXISTS sp_top_products;
DROP PROCEDURE IF EXISTS sp_update_order_status;
DELIMITER $$

CREATE PROCEDURE sp_monthly_report(IN p_year INT)
BEGIN
    SELECT * FROM vw_monthly_sales WHERE sales_year = p_year ORDER BY sales_month;
END$$

CREATE PROCEDURE sp_yearly_report()
BEGIN
    SELECT sales_year, SUM(total_orders) AS orders, SUM(revenue) AS revenue, SUM(profit) AS profit
    FROM vw_monthly_sales GROUP BY sales_year ORDER BY sales_year;
END$$

CREATE PROCEDURE sp_customer_history(IN p_customer_id INT)
BEGIN
    SELECT o.order_id, o.order_date, o.order_status, p.amount
    FROM orders o JOIN payments p ON p.order_id = o.order_id
    WHERE o.customer_id = p_customer_id ORDER BY o.order_date, o.order_id;
END$$

CREATE PROCEDURE sp_top_products(IN p_from DATE, IN p_to DATE, IN p_limit INT)
BEGIN
    SELECT product_name, SUM(quantity) AS units, SUM(revenue) AS revenue
    FROM vw_sales_detail WHERE order_date BETWEEN p_from AND p_to
    GROUP BY product_id, product_name ORDER BY revenue DESC LIMIT p_limit;
END$$

-- Allows only one safe change: a Shipped order becomes Delivered (and its pending payment becomes Paid).
CREATE PROCEDURE sp_update_order_status(IN p_order_id INT)
BEGIN
    DECLARE v_status VARCHAR(20);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
    START TRANSACTION;
    SELECT order_status INTO v_status FROM orders WHERE order_id = p_order_id FOR UPDATE;
    IF v_status IS NULL OR v_status <> 'Shipped' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order not found or not in Shipped status';
    END IF;
    UPDATE orders SET order_status = 'Delivered' WHERE order_id = p_order_id;
    UPDATE payments SET payment_status = 'Paid' WHERE order_id = p_order_id;
    COMMIT;
    SELECT p_order_id AS order_id, 'Delivered' AS new_status;
END$$
DELIMITER ;
