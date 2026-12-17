use dataanalytics;

--  which categories contribute the most to overall sales
with category_sales as(
select 
category,
sum(sales_amount) as total_sales
from gold_fact_sales f
left join gold_dim_products p
on p.product_key = f.product_key
group by category)

select category,
total_sales,
sum(total_sales) over() as overall_sales,
concat(round((total_sales / sum(total_sales) over())* 100,2),'%') as percentage_of_total

from category_sales
order by total_sales desc;


-- Category order counts; an order can appear in multiple categories.
-- Percentage uses the sum of category-level distinct order counts.

with category_order as(
select 
category,
count(distinct order_number) as total_orders
from gold_fact_sales f
left join gold_dim_products p
on p.product_key = f.product_key
group by category)

select category,
total_orders,
sum(total_orders) over() as total_category_order_counts,
concat(round((total_orders / sum(total_orders) over())* 100,2),'%') as percentage_of_total

from category_order
order by total_orders desc;
