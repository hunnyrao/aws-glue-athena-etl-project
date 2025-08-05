-- Sales by Year
SELECT year(order_date) AS year, SUM(sales_amount) AS total_sales
FROM reatil_db.sales_data_processed
GROUP BY year(order_date);

-- Sales by Month
SELECT date_format(order_date, '%Y-%m') AS month, SUM(sales_amount) AS total_sales
FROM reatil_db.sales_data_processed
GROUP BY month;

-- Top 5 Customers
SELECT customername, SUM(sales_amount) AS total_sales
FROM reatil_db.sales_data_processed
GROUP BY customername
ORDER BY total_sales DESC
LIMIT 5;
