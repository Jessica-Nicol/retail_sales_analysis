-- Q1. What is the total sales for each category?
SELECT product_category, sum(total_amount) AS total_sales
FROM retail_sales_dataset
GROUP BY product_category
ORDER BY total_sales DESC;

-- Q2. What are the top 10 transactions by value?
SELECT transaction_ID, total_amount
FROM retail_sales_dataset
ORDER BY total_amount DESC
LIMIT 10;

-- Q3. What are the sales by gender?
SELECT gender, sum(total_amount) AS total_sales
FROM retail_sales_dataset
GROUP BY gender;

-- Q4. What are the sales by age group?
SELECT 
CASE
WHEN age BETWEEN 18 AND 25 THEN '18-25'
WHEN age BETWEEN 26 AND 35 THEN '26-35'
WHEN age BETWEEN 36 AND 45 THEN '36-45'
WHEN age BETWEEN 46 AND 55 THEN '46-55'
ELSE '56+'
END AS 'age_group',
sum(total_amount) as total_sales
FROM retail_sales_dataset
GROUP BY age_group
ORDER BY total_sales DESC;

-- Q5. What is the quantity sold by category?
SELECT product_category, sum(quantity) AS total_quantity
FROM retail_sales_dataset
GROUP BY product_category
ORDER BY total_quantity DESC;

-- Q6. Monthly sales trends?
SELECT 
YEAR(`date`) AS year,
MONTH(`date`) AS month,
sum(total_amount) as monthly_sales
FROM retail_sales_dataset
GROUP BY YEAR(`date`), MONTH(`date`)
ORDER BY year, month;

-- Q7. Average spend per gender and category
SELECT gender, product_category, AVG(total_amount) as average_spend
FROM retail_sales_dataset
GROUP BY gender, product_category
ORDER BY average_spend DESC;
