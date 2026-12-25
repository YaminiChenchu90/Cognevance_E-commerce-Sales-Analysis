USE cognevance_ecommerce;

-- Q18: Monthly sales report
-- Reads the monthly view in date order.
SELECT * FROM vw_monthly_sales ORDER BY sales_year, sales_month;

-- Q19: Yearly sales report
-- Totals per year, with average order value (revenue divided by orders).
SELECT YEAR(order_date) AS sales_year, COUNT(DISTINCT order_id) AS orders, SUM(revenue) AS revenue,
       SUM(profit) AS profit, ROUND(SUM(revenue)/COUNT(DISTINCT order_id),2) AS avg_order_value
FROM vw_sales_detail GROUP BY YEAR(order_date) ORDER BY sales_year;

-- Q20: Month-over-month revenue growth
-- LAG fetches the previous month's revenue so the percentage change can be calculated. The first month is NULL.
SELECT sales_year, sales_month, revenue,
       ROUND((revenue - LAG(revenue) OVER w) * 100 / LAG(revenue) OVER w, 1) AS growth_pct
FROM vw_monthly_sales
WINDOW w AS (ORDER BY sales_year, sales_month)
ORDER BY sales_year, sales_month;

-- Q21: Year-over-year revenue growth
-- Compares each year's revenue with the year before.
WITH y AS (SELECT sales_year, SUM(revenue) AS revenue FROM vw_monthly_sales GROUP BY sales_year)
SELECT sales_year, revenue,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY sales_year)) * 100 / LAG(revenue) OVER (ORDER BY sales_year), 1) AS yoy_growth_pct
FROM y ORDER BY sales_year;

-- Q22: Top 10 customers
-- Ranks customers by total spend (lifetime value).
SELECT RANK() OVER (ORDER BY lifetime_value DESC) AS rnk, customer_name, city, total_orders, lifetime_value
FROM vw_customer_summary ORDER BY lifetime_value DESC, customer_id LIMIT 10;

-- Q23: Repeat versus one-time buyers
-- Groups buyers by how often they ordered and compares their share of revenue.
SELECT CASE WHEN total_orders = 1 THEN 'One-time' WHEN total_orders <= 5 THEN '2-5 orders' ELSE '6+ orders' END AS segment,
       COUNT(*) AS customers, SUM(lifetime_value) AS revenue,
       ROUND(SUM(lifetime_value)*100 / SUM(SUM(lifetime_value)) OVER (), 1) AS revenue_share_pct
FROM vw_customer_summary WHERE total_orders > 0 GROUP BY segment ORDER BY revenue DESC;

-- Q24: Payment method performance
-- Orders per payment method and the percentage that ended cancelled or returned.
SELECT p.payment_method, COUNT(*) AS orders,
       ROUND(SUM(o.order_status IN ('Cancelled','Returned'))*100/COUNT(*),1) AS failed_order_pct
FROM payments p JOIN orders o ON o.order_id = p.order_id
GROUP BY p.payment_method ORDER BY orders DESC;

-- Q25: Order status summary
-- How many orders, and how much order value, fall under each status.
SELECT o.order_status, COUNT(*) AS orders, SUM(p.amount) AS order_value
FROM orders o JOIN payments p ON p.order_id = o.order_id GROUP BY o.order_status ORDER BY orders DESC;
