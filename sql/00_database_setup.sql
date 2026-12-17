-- MySQL 8.0+ | Run once in a new database.
create database if not exists dataanalytics;
use dataanalytics;

create table if not exists gold_dim_customers (
 customer_key int primary key, customer_id int, customer_number varchar(50),
 first_name varchar(100), last_name varchar(100), country varchar(100),
 marital_status varchar(50), gender varchar(50), birthdate date, create_date date
);
create table if not exists gold_dim_products (
 product_key int primary key, product_id int, product_number varchar(100),
 product_name varchar(255), category_id varchar(50), category varchar(100),
 subcategory varchar(100), maintenance varchar(50), cost decimal(12,2),
 product_line varchar(100), start_date date
);
create table if not exists gold_fact_sales (
 order_number varchar(50), product_key int, customer_key int,
 order_date date, shipping_date date, due_date date,
 sales_amount decimal(14,2), quantity int, price decimal(14,2),
 index (product_key), index (customer_key), index (order_date)
);

-- Copy the CSVs into the folder returned by this command.
show variables like 'secure_file_priv';
-- Replace the example paths below with that folder. Run imports only on empty tables.

load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_customers.csv'
into table gold_dim_customers
character set utf8mb4
fields terminated by ',' optionally enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows
(customer_key, customer_id, customer_number, first_name, last_name, country, marital_status, gender, @birthdate, create_date)
set birthdate = nullif(@birthdate, '');

load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_products.csv'
into table gold_dim_products
character set utf8mb4
fields terminated by ',' optionally enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows
(product_key, product_id, product_number, product_name, category_id, @category, @subcategory, @maintenance, cost, product_line, start_date)
set category = nullif(@category, ''), subcategory = nullif(@subcategory, ''), maintenance = nullif(@maintenance, '');

load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/fact_sales.csv'
into table gold_fact_sales
character set utf8mb4
fields terminated by ',' optionally enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows
(order_number, product_key, customer_key, @order_date, shipping_date, due_date, sales_amount, quantity, price)
set order_date = nullif(@order_date, '');

-- Expected counts: 18484, 295, 60398.
select count(*) from gold_dim_customers;
select count(*) from gold_dim_products;
select count(*) from gold_fact_sales;
