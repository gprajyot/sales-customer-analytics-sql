use dataanalytics;
select order_date,
sales_amount
from gold_fact_sales

order by order_date;

-- data without null values using filter

select order_date,
sales_amount
from gold_fact_sales
where order_date is not null
order by order_date;

-- total sales by order_date
select order_date,
sum(sales_amount) as total_sales
from gold_fact_sales
where order_date is not null
group by order_date
order by order_date;

-- total sales by order_date Years
select 
year(order_date) as order_year,
sum(sales_amount) as total_sales
from gold_fact_sales
where order_date is not null
group by year(order_date)
order by year(order_date);

-- Now also include total_customer and total quantity by order date or year
select 
year(order_date) as order_year,
sum(sales_amount) as total_sales,
count(distinct customer_key) as total_customers,
sum(quantity) as total_quantity
from gold_fact_sales
where order_date is not null
group by year(order_date)
order by year(order_date);

-- by month to find out which month will be the best for sales 
select 
month(order_date) as order_month,
sum(sales_amount) as total_sales,
count(distinct customer_key) as total_customers,
sum(quantity) as total_quantity
from gold_fact_sales
where order_date is not null
group by month(order_date)
order by month(order_date);

-- Cumulative analysis

-- calculate the total sales per month and
-- the running total of sales over time
select 
order_date,
total_sales,
sum(total_sales) over(order by order_date) as running_total_sale
from(
select 
date_format(order_date, '%Y-%m-01') as order_date,
sum(sales_amount) as total_sales
from gold_fact_sales
where order_date is not null
group by date_format(order_date, '%Y-%m-01')
)t ;

-- Three-month moving average of monthly average prices

select 
order_date,
total_sales,
sum(total_sales) over(order by order_date) as running_total_sale,
avg(avg_price) over(order by order_date rows between 2 preceding and current row) as moving_avg_price
from(
select 
date_format(order_date, '%Y-%m-01') as order_date,
sum(sales_amount) as total_sales,
round(avg(price),0) as avg_price
from gold_fact_sales
where order_date is not null
group by date_format(order_date, '%Y-%m-01')
)t ;
