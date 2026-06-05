CREATE TABLE basket_details(customer_id INT,product_id INT,basket_date DATE,
basket_count INT);

SELECT*FROM basket_details;
-- BASIC QUERIES
-- 1.Display all records.
SELECT * FROM basket_details;

-- 2.Display only customer_id and product_id.
SELECT customer_id,product_id
FROM basket_details;

-- 3.Find all purchases made on a 2019-06-19.
SELECT  * FROM basket_details
WHERE basket_date='2019-06-19';

-- 4.Show records where basket_count is greater than 2.
SELECT * FROM basket_details
WHERE basket_count>2;
-- 5.Sort records by basket_count in descending order.
SELECT * FROM basket_details
ORDER BY basket_count DESC;
-- 6.Find the total number of records.
SELECT COUNT(*) AS total_records
FROM basket_details;
-- 7.Find the unique customers.
SELECT DISTINCT customer_id
FROM basket_details;
-- 8.Find the unique products.
SELECT DISTINCT product_id
FROM basket_details;
-- 9.Display the first 20 records.
SELECT * FROM basket_details
LIMIT 20;
-- 10.Find the minimum basket_count. 
SELECT MIN(basket_count) AS min_count
FROM basket_details;

-- INTERMEDIATE QUERIES
-- 11.Find the maximum basket_count.
SELECT MAX(basket_count)
FROM basket_details;

-- 12.Find the average basket_count.
SELECT AVG(basket_count)
FROM basket_details;
-- 13.Find the total basket_count sold.
SELECT SUM(basket_count)
FROM basket_details;
-- 14.Count purchases made by each customer.
SELECT customer_id,COUNT(*) AS total_purchases
FROM basket_details
GROUP BY customer_id;
-- 15.Count purchases for each product.
SELECT product_id,COUNT(*) AS total
FROM basket_details
GROUP BY product_id;

-- 16.Find the top 10 customers with the most purchases.
SELECT customer_id,COUNT(*) AS  most_purchases
FROM basket_details
GROUP BY customer_id
ORDER BY customer_id DESC
LIMIT 10;
-- 17.Find the top 10 products with the highest basket_count.
SELECT product_id, basket_count AS highest_count
FROM basket_details
ORDER BY basket_count DESC
LIMIT 10;

-- 18.Find total quantity purchased by each customer.
SELECT customer_id,SUM(basket_count) AS total_quantity
FROM basket_details
GROUP BY customer_id;
-- 19.Find total quantity sold for each product.
SELECT product_id,SUM(basket_count) AS total_quantity
FROM basket_details
GROUP BY product_id;

-- 20.Find the number of purchases made on each date.
SELECT basket_date,COUNT(customer_id)
FROM basket_details
GROUP BY basket_date;

-- ADVANCED QUERIES
-- 21.Find customers who purchased more than 10 times.
SELECT customer_id,COUNT(*) AS purchased
FROM basket_details
GROUP BY customer_id 
HAVING COUNT(*)>10;

-- 22.Find products purchased by more than 50 customers.
SELECT product_id,
       COUNT(*) AS purchase_count
FROM basket_details
GROUP BY product_id
HAVING COUNT(*) > 50;
-- 23.Find the customer with the highest total basket_count.
SELECT customer_id,SUM(basket_count) AS total_count
FROM basket_details
GROUP BY customer_id
ORDER BY total_count DESC
LIMIT 1;

-- 24.Find the product with the highest total sales.
SELECT product_id,SUM(basket_count) AS total_sales
FROM basket_details
GROUP BY product_id
ORDER BY total_sales DESC
LIMIT 1;
-- 25.Find the average basket_count per day.
SELECT basket_date,AVG(basket_count) AS avg_count
FROM basket_details
GROUP BY basket_date;
-- 26.Find dates where total sales exceeded the overall average.
SELECT basket_date,
       SUM(basket_count) AS total_sales
FROM basket_details
GROUP BY basket_date
HAVING SUM(basket_count) >
(
    SELECT AVG(basket_count)
    FROM basket_details
);
-- 27.Find customers who bought more than one product.
      SELECT customer_id, COUNT(DISTINCT product_id) AS products_bought
FROM basket_details
GROUP BY customer_id
HAVING COUNT(DISTINCT product_id) > 1;
-- 28.Rank customers based on total quantity purchased.
SELECT customer_id,
       SUM(basket_count) AS total_quantity,
       RANK() OVER(ORDER BY SUM(basket_count) DESC) AS customer_rank
FROM basket_details
GROUP BY customer_id;
-- 29.Rank products based on total sales.
SELECT product_id,
       SUM(basket_count) AS total_sales,
       RANK() OVER(ORDER BY SUM(basket_count) DESC) AS product_rank
FROM basket_details
GROUP BY product_id;
-- 30.Find the top 5 sales dates by total basket_count.
SELECT basket_date,
     SUM(basket_count) AS total_count
FROM basket_details
GROUP BY basket_date
ORDER BY total_count DESC
LIMIT 5;
