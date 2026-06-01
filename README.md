# FNP-SALES-ANALYSIS-SQL---KAVYA-SINGH
# Q1. Find the total revenue generated across all the products.
Select sum(total_amount) as 'Total Revenue' from orders;


# Q2. Find the average of customers spending on products.
select avg(total_amount) as 'Average Customer Spendings' from orders;
    
# Q3. Calculate the average time taken in days for orders to deliver.
select avg(datediff(delivery_date,order_date))from orders;

select round(avg(datediff(delivery_date, order_date)),2) as 'Average Delivery time take in Days' from orders;

# Q4. Find the total revenue by morning, afternoon and evening.
SELECT 
    CASE
        WHEN HOUR(delivery_time) < 12 THEN 'Morning'
        when hour(delivery_time) < 18 THEN 'Afternoon'
        else 'Evening'
    END AS Time_Of_Sale,
    sum(Total_amount) as 'Total Revenue'
    from orders group by Time_Of_Sale;
    
# Q5. List total revenue generated month by month.
SELECT 
    MONTHNAME(delivery_date) AS Month_name,
    SUM(total_amount) AS 'Total Revenue'
FROM
    orders
    group by  monthname(delivery_date), month(Delivery_date) order by month(delivery_date);

# Q6. Calculate which product categories gave what average revenue.
SELECT 
    products.category AS 'Product Category',
    round(AVG(orders.total_amount),2) AS 'Average Revenue'
FROM
    products
        JOIN
    orders ON products.product_id = orders.product_id group by products.category;
    
        
# Q7. Determine which 10 products are giving the most revenue.
SELECT 
    products.product_name AS Product_Name,
    SUM(orders.total_amount) AS Total_Revenue
FROM
    products
        JOIN
    orders ON products.product_id = orders.product_id group by product_name order by Total_revenue desc limit 10;

# Q8. List which 10 cities are placing the highest number of orders.
SELECT 
    customers.city AS customer_city, 
    count(orders.order_id) AS Number_of_orders
FROM
    customers
        JOIN
    orders ON customers.customer_id = orders.customer_id 
    group by customer_city order by number_of_orders desc limit 10;
    
    
# Q9. Compare the total revenue generated from different occasions.
SELECT 
    products.occasion AS 'Product Occasion',
    SUM(orders.total_amount) AS Total_Revenue
FROM
    products
        JOIN
    orders ON products.product_id = orders.product_id group by products.occasion;


# Q10. Find out which products are most popular during specific occasions.
select * from 
  (Select products.occasion as 'Product Occasion',
 products.product_name as 'Product Name',
 sum(orders.total_amount) as 'Total Revenue',
 dense_rank() over(partition by products.occasion order by sum(orders.total_amount) desc) as `ProductRank`
 from 
 products join orders on products.product_id = orders.product_id 
 group by products.occasion, products.product_name) as Popular_Products_by_Occasion where product_rank <= 5;
 

 
 
