USE cognevance_ecommerce;

-- Q13: GROUP BY category
-- Revenue, profit and profit margin for each category.
SELECT category_name, SUM(quantity) AS units, SUM(revenue) AS revenue, SUM(profit) AS profit,
       ROUND(SUM(profit)*100/SUM(revenue),1) AS margin_pct
FROM vw_sales_detail GROUP BY category_name ORDER BY revenue DESC;

-- Q14: GROUP BY with HAVING
-- HAVING filters groups after totals are calculated: cities with revenue above 5 lakh (500,000).
SELECT city, COUNT(DISTINCT order_id) AS orders, SUM(revenue) AS revenue
FROM vw_sales_detail GROUP BY city HAVING SUM(revenue) > 500000 ORDER BY revenue DESC;

-- Q15: Scalar subquery
-- Counts buyers whose total spend is above the average buyer's spend.
SELECT COUNT(*) AS above_average_buyers FROM vw_customer_summary
WHERE lifetime_value > (SELECT AVG(lifetime_value) FROM vw_customer_summary WHERE total_orders > 0);

-- Q16: Correlated subquery
-- The best-selling product (by revenue) inside each category. The inner query is evaluated for each category.
WITH product_revenue AS (
  SELECT category_name, product_name, SUM(revenue) AS revenue
  FROM vw_sales_detail GROUP BY category_name, product_name)
SELECT category_name, product_name, revenue FROM product_revenue pr
WHERE revenue = (SELECT MAX(revenue) FROM product_revenue x WHERE x.category_name = pr.category_name)
ORDER BY revenue DESC;

-- Q17: Subquery with NOT IN
-- Counts customers with no order in the last quarter of 2025 who had ordered before then.
SELECT COUNT(DISTINCT customer_id) AS inactive_customers FROM orders
WHERE order_date < '2025-10-01'
  AND customer_id NOT IN (SELECT customer_id FROM orders WHERE order_date >= '2025-10-01');
