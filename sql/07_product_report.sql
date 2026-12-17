use dataanalytics;

/*
===============================================================================
Product Report
===============================================================================
Purpose:
    - This report consolidates key product metrics and behaviors.

Highlights:
    1. Gathers essential fields such as product name, category, subcategory, and cost.
    2. Segments products by revenue to identify High-Performers, Mid-Range, or Low-Performers.
    3. Aggregates product-level metrics:
       - total orders
       - total sales
       - total quantity sold
       - total customers (unique)
       - lifespan (in months)
    4. Calculates valuable KPIs:
       - recency (months since last sale)
       - average order revenue (AOR)
       - average monthly revenue
===============================================================================
*/
-- =============================================================================
-- Create Report: gold_report_products
-- =============================================================================

create or replace view gold_product_report as
with base_query as (
/* -----------------------------------------------------------------------
1. Base Query : Retrieves core columns from fact_sales and dim_product tables
-------------------------------------------------------------------------
*/
select 
f.order_number, 
f.order_date,
f.customer_key,
f.sales_amount,
f.quantity,
p.product_key,
p.product_number,
p.product_name,
p.category,
p.subcategory,
p.cost
from
gold_fact_sales f left join gold_dim_products p
on p.product_key = f.product_key
where order_date is not null) -- only consider valid sales date


,product_aggregations as(


/*---------------------------------------------------------------------------
2) Product Aggregations: Summarizes key metrics at the product level
---------------------------------------------------------------------------*/
select 
product_number,
product_name,
category,
subcategory,
cost,
timestampdiff(month,min(order_date),max(order_date)) as lifespan,
max(order_date) as last_sales_date,
count(distinct order_number) as total_orders,
sum(sales_amount) total_sales,
sum(quantity) total_quantity,
count(distinct customer_key) total_customers,
round(avg(cast(sales_amount as float)/ nullif(quantity,0)),2) as avg_selling_price
from base_query
group by product_number,
product_name,
category,
subcategory,
cost
)

select product_number,
product_name,
category,
subcategory,
cost,
last_sales_date,
timestampdiff(month,last_sales_date,curdate()) as recency,
case when total_sales > 50000 then 'High Performance'
     when total_sales >= 10000 then 'Mid Range'
     else 'Low Performance'
end product_segment,
lifespan,
total_orders,
total_sales,
total_quantity,
total_customers,
avg_selling_price,

-- Compute average order value (AVO)
case when total_sales = 0  then 0
     else total_sales / total_orders
end avg_order_revenue,

 -- compute average monthly spend
 case when lifespan = 0 then total_sales
     else total_sales / lifespan
 end as avg_monthly_revenue
 
 from product_aggregations;
 
 select * from gold_product_report;
