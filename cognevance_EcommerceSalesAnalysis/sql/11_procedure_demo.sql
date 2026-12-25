USE cognevance_ecommerce;

-- Q29: Monthly report procedure
-- Returns the 12 monthly rows for 2025.
CALL sp_monthly_report(2025);

-- Q30: Yearly report procedure
-- Returns one row per year.
CALL sp_yearly_report();

-- Q31: Customer history procedure
-- All orders of customer 1.
CALL sp_customer_history(1);

-- Q32: Top products procedure
-- Top 5 products by revenue in the 2025 festive months.
CALL sp_top_products('2025-10-01','2025-11-30',5);
