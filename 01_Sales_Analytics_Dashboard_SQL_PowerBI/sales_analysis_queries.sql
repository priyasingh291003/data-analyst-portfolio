-- Sales Analytics Dashboard SQL Queries

SELECT SUM(Revenue) AS total_revenue, SUM(Profit) AS total_profit,
       COUNT(DISTINCT Order_ID) AS total_orders,
       AVG(Revenue) AS average_order_value
FROM sales_data;

SELECT Month, SUM(Revenue) AS monthly_revenue, SUM(Profit) AS monthly_profit
FROM sales_data
GROUP BY Month
ORDER BY Month;

SELECT Region, SUM(Revenue) AS revenue, SUM(Profit) AS profit
FROM sales_data
GROUP BY Region
ORDER BY revenue DESC;

SELECT Product, Category, SUM(Revenue) AS revenue, SUM(Profit) AS profit, SUM(Quantity) AS units_sold
FROM sales_data
GROUP BY Product, Category
ORDER BY revenue DESC
LIMIT 10;

SELECT Category, SUM(Revenue) AS revenue, SUM(Profit) AS profit,
       ROUND(SUM(Profit)*100.0/SUM(Revenue),2) AS profit_margin_percentage
FROM sales_data
GROUP BY Category
ORDER BY revenue DESC;