-- Creating Dabase Structure --

create database fnp_sales_data;

use fnp_sales_data;

create table customers(
	customer_id varchar(5) primary key,
    customer_name varchar(50) not null,
    city varchar(50) not null,
    contact_number varchar(15) not null,
    email_id varchar(100) not null,
    gender varchar(10) not null,
    address varchar(200) not null
);

create table products(
	product_id int primary key,
    product_name varchar(50) not null,
    category varchar(50) not null,
    price float not null,
    occasion varchar(30) not null
);

create table orders(
	order_id int primary key,
    customer_id varchar(5) not null,
    product_id int not null,
    quantity int not null,
    order_date varchar(15) not null,
    order_time time not null,
    delivery_date varchar(15) not null,
    delivery_time time not null,
    foreign key(customer_id) references customers(customer_id),
    foreign key(product_id) references products(product_id)
);

-- Quering the tables

select * from customers;

select * from products;

select * from orders;

-- Transforming Data


-- Answers to find

# Q1. Find the total revenue generated across all the products.


# Q2. Find the average of customers spending on products.

    
# Q3. Calculate the average time taken in days for orders to deliver.


# Q4. Find the average revenue by morning, afternoon and evening.

    
# Q5. List total revenue generated month by month.


# Q6. Calculate which product categories gave what revenue.
    
        
# Q7. Determine which 10 products are giving the most revenue.


# Q8. List which 10 cities are placing the highest number of orders.


# Q9. Compare the total revenue generated from different occasions.


# Q10. Find out which products are most popular during specific occasions.
