# Customer Basket Analysis Using SQL

## Project Overview

This project analyzes customer basket purchase data using SQL. The dataset contains customer IDs, product IDs, purchase dates, and basket quantities. The goal is to identify purchasing patterns and generate useful business insights.

## Project Objectives
- Analyze customer purchasing behavior.
- Identify popular products.
- Find customers with the highest purchases.
- Analyze basket quantity trends.
- Generate business insights using SQL queries.

## Key Questions Answered
### Beginner Level
- Display all records.
- Display only customer_id and product_id.
- Find all purchases made on a specific date.
- Show records where basket_count is greater than 2.
- Sort records by basket_count in descending order.
- Find the total number of records.
- Find the unique customers.
- Find the unique products.
- Display the first 20 records.
- Find the minimum basket_count.
### Intermediate Level
- Find the maximum basket_count.
- Find the average basket_count.
- Find the total basket_count sold.
- Count purchases made by each customer.
- Count purchases for each product.
- Find the top 10 customers with the most purchases.
- Find the top 10 products with the highest basket_count.
- Find total quantity purchased by each customer.
- Find total quantity sold for each product.
- Find the number of purchases made on each date.
### Advanced Level
- Find customers who purchased more than 10 times.
- Find products purchased by more than 50 customers.
- Find the customer with the highest total basket_count.
- Find the product with the highest total sales.
- Find the average basket_count per day.
- Find dates where total sales exceeded the overall average.
- Find customers who bought more than one product.
- Rank customers based on total quantity purchased.
- Rank products based on total sales.
- Find the top 5 sales dates by total basket_count.

## Data Description
| Column Name  | Description                    |
| ------------ | ------------------------------ |
| customer_id  | Unique customer identifier     |
| product_id   | Unique product identifier      |
| basket_date  | Date of purchase               |
| basket_count | Quantity of products purchased |

## Tools Used
- SQL (PostgreSQL/MySQL)
- GitHub
- CSV Dataset

## SQL Analysis and Queries
## BASIC QUERIES	
### 1.Display all records.
```sql
SELECT * FROM basket_details;
```
### 2.Display only customer_id and product_id.
```sql
SELECT customer_id,product_id
FROM basket_details;
```
### 3.Find all purchases made on a 2019-06-19.
```sql
SELECT  * FROM basket_details
WHERE basket_date='2019-06-19';
```
### 4.Show records where basket_count is greater than 2.
```sql
SELECT * FROM basket_details
WHERE basket_count>2;
```
### 5.Sort records by basket_count in descending order.
```sql
SELECT * FROM basket_details
ORDER BY basket_count DESC;
```
### 6.Find the total number of records.
```sql
SELECT COUNT(*) AS total_records
FROM basket_details;
```
### 7.Find the unique customers.
```sql
SELECT DISTINCT customer_id
FROM basket_details;
```
### 8.Find the unique products.
```sql
SELECT DISTINCT product_id
FROM basket_details;
```
### 9.Display the first 20 records.
```sql
SELECT * FROM basket_details
LIMIT 20;
```
### 10.Find the minimum basket_count. 
```sql
SELECT MIN(basket_count) AS min_count
FROM basket_details;
```
## INTERMEDIATE QUERIES
### 11.Find the maximum basket_count.
```sql
SELECT MAX(basket_count)
FROM basket_details;
```
### 12.Find the average basket_count.
```sql
SELECT AVG(basket_count)
FROM basket_details;
```
### 13.Find the total basket_count sold.
```sql
SELECT SUM(basket_count)
FROM basket_details;
```
### 14.Count purchases made by each customer.
```sql
SELECT customer_id,COUNT(*) AS total_purchases
FROM basket_details
GROUP BY customer_id;
```
### 15.Count purchases for each product.
```sql
SELECT product_id,COUNT(*) AS total
FROM basket_details
GROUP BY product_id;
```
### 16.Find the top 10 customers with the most purchases.
```sql
SELECT customer_id,COUNT(*) AS  most_purchases
FROM basket_details
GROUP BY customer_id
ORDER BY customer_id DESC
LIMIT 10;
```
### 17.Find the top 10 products with the highest basket_count.
```sql
SELECT product_id, basket_count AS highest_count
FROM basket_details
ORDER BY basket_count DESC
LIMIT 10;
```
### 18.Find total quantity purchased by each customer.
```sql
SELECT customer_id,SUM(basket_count) AS total_quantity
FROM basket_details
GROUP BY customer_id;
```
### 19.Find total quantity sold for each product.
```sql
SELECT product_id,SUM(basket_count) AS total_quantity
FROM basket_details
GROUP BY product_id;
````
### 20.Find the number of purchases made on each date.
```sql
SELECT basket_date,COUNT(customer_id)
FROM basket_details
GROUP BY basket_date;
```
## ADVANCED QUERIES
### 21.Find customers who purchased more than 10 times.
```sql
SELECT customer_id,COUNT(*) AS purchased
FROM basket_details
GROUP BY customer_id 
HAVING COUNT(*)>10;
```
### 22.Find products purchased by more than 50 customers.
```sql
SELECT product_id,
       COUNT(*) AS purchase_count
FROM basket_details
GROUP BY product_id
HAVING COUNT(*) > 50;
```
### 23.Find the customer with the highest total basket_count.
```sql
SELECT customer_id,SUM(basket_count) AS total_count
FROM basket_details
GROUP BY customer_id
ORDER BY total_count DESC
LIMIT 1;
```
### 24.Find the product with the highest total sales.
```sql
SELECT product_id,SUM(basket_count) AS total_sales
FROM basket_details
GROUP BY product_id
ORDER BY total_sales DESC
LIMIT 1;
```
### 25.Find the average basket_count per day.
```sql
SELECT basket_date,AVG(basket_count) AS avg_count
FROM basket_details
GROUP BY basket_date;
```
### 26.Find dates where total sales exceeded the overall average.
```sql
SELECT basket_date,
       SUM(basket_count) AS total_sales
FROM basket_details
GROUP BY basket_date
HAVING SUM(basket_count) >
(
    SELECT AVG(basket_count)
    FROM basket_details
);
```
### 27.Find customers who bought more than one product.
```sql
SELECT customer_id, COUNT(DISTINCT product_id) AS products_bought
FROM basket_details
GROUP BY customer_id
HAVING COUNT(DISTINCT product_id) > 1;
```
### 28.Rank customers based on total quantity purchased.
```sql
SELECT customer_id,
       SUM(basket_count) AS total_quantity,
       RANK() OVER(ORDER BY SUM(basket_count) DESC) AS customer_rank
FROM basket_details
GROUP BY customer_id;
```
### 29.Rank products based on total sales.
```sql
SELECT product_id,
       SUM(basket_count) AS total_sales,
       RANK() OVER(ORDER BY SUM(basket_count) DESC) AS product_rank
FROM basket_details
GROUP BY product_id;
```
### 30.Find the top 5 sales dates by total basket_count.
```sql
SELECT basket_date,
     SUM(basket_count) AS total_count
FROM basket_details
GROUP BY basket_date
ORDER BY total_count DESC
LIMIT 5;
```
## Key Insights
- The dataset contains 15,000 purchase records.
- Multiple customers purchased products repeatedly.
- Some products have significantly higher basket counts than others.
- Customer purchasing behavior varies across the dataset.
- High-performing products contribute a major portion of total purchases.

## Conclusion

This SQL project successfully analyzed customer basket data and generated meaningful insights regarding customer behavior and product performance. SQL queries were used to summarize, filter, and aggregate data, helping identify trends and support data-driven decision-making.
