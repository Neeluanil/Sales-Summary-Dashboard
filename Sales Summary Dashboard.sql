CREATE TABLE retail_sales_dataset(transaction_id INT , date DATE,customer_id VARCHAR(50),gender VARCHAR(50),Age INT,Product_category VARCHAR(50),Quantity INT,price_per_unit INT,Total_amount INT);

COPY public.retail_sales_dataset 
FROM 'C:\retail_sales_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE,DELIMITER ',');

SELECT * FROM public.retail_sales_dataset;
--1
SELECT *,count( * ) FROM public.retail_sales_dataset GROUP BY transaction_id,date ,customer_id,gender,age,product_category,quantity,price_per_unit,total_amount
HAVING count( * ) > 1;
--2 
-- checking for null values
 SELECT * FROM public.retail_sales_dataset 
 WHERE date IS NULL OR
 customer_id IS NULL OR
 gender IS NULL OR 
 age IS NULL OR 
 product_category IS NULL OR 
 quantity IS NULL OR
 price_per_unit IS NULL OR 
 total_amount IS NULL;
 --
 SELECT transaction_id,
 COALESCE(customer_id,'Unknown'),
 COALESCE(gender,'Unknown'),
 COALESCE(age ,0),
 COALESCE(product_category,'Unknown'),
 COALESCE(quantity,0),
 COALESCE(price_per_unit,0),
 COALESCE(total_amount,0)
 FROM public.retail_sales_dataset;
 --3
 SELECT sum(total_amount) AS Total_sales_revenue FROM public.retail_sales_dataset;
 --4
 SELECT avg(total_amount) AS avg_order_value FROM public.retail_sales_dataset;
 --5 
SELECT EXTRACT(MONTH FROM date) AS sales_month,sum( total_amount) AS monthly_sales FROM public.retail_sales_dataset
GROUP BY EXTRACT(MONTH FROM date) 
ORDER BY sales_month;
--6
SELECT  EXTRACT(MONTH FROM date ) AS sales_month,sum( total_amount) AS monthly_sales FROM public.retail_sales_dataset
GROUP BY EXTRACT(MONTH FROM date) 
ORDER BY monthly_sales DESC LIMIT 1;

SELECT  EXTRACT(MONTH FROM date ) AS sales_month,sum( total_amount) AS monthly_sales FROM public.retail_sales_dataset
GROUP BY EXTRACT(MONTH FROM date) 
ORDER BY monthly_sales LIMIT 1;
--7
SELECT SUM(total_amount) AS total_sales_revenue,
AVG(total_amount) AS avg_order_value,
COUNT(*) AS total_transactions,
SUM(quantity) AS total_quantity_sold
FROM public.retail_sales_dataset;