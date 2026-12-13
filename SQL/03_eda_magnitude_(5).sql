/*====================================================================================================================
 - MAGNITUDE
 - Compare the measure value by categories.
 - It helps understand the importance of different categories.
======================================================================================================================*/

-- 1. Find total customers by countries
select country,count(distinct customer_key) as total_customers
from dim_customers
group by country
order by total_customers desc;

-- 2. Find total customers by gender
select gender,count(distinct customer_key) as total_customers
from dim_customers
group by gender
order by total_customers desc;

-- 3. Find total customers by category
select 
p.category,
count(distinct customer_key) as total_customers
from fact_sales as fs
left join dim_products as p
on fs.product_key = p.product_key
group by p.category 
order by p.category ;

-- 4. Avg cost in each category
select category, avg(cost) as avg_product_cost
from dim_products
group by category
order by avg_product_cost desc;

-- 5. Total revenue generate for each category
select p.category, sum(fs.sales_amount) as total_revenue
from fact_sales as fs
left join dim_products as p
on fs.product_key = p.product_key
group by p.category
order by total_revenue desc;

-- 6. Revenue generate by each customer
select 
c.customer_key,
concat(c.first_name,' ',c.last_name) as customer_name,
sum(fs.sales_amount) as total_revenue
from fact_sales as fs
left join dim_customers as c
on fs.customer_key = c.customer_key
group by 
c.customer_key,
c.first_name,
c.last_name
order by total_revenue desc
limit 10 ;

-- 7. Distribution of sold items across countries
select 
c.country,
sum(fs.quantity) as total_quantity
from fact_sales as fs
left join dim_customers as c
on fs.customer_key = c.customer_key
group by 
c.country
order by total_quantity desc;


-- 8. CATEGORY'S PERCENTAGE DISTRIBUTION TO OVERALL REVENUE
select p.category,
sum(fs.sales_amount) as total_revenue,
round(sum(fs.sales_amount)*100/(select sum(sales_amount) from fact_sales),2) as revenue_contribution_pct
from fact_sales as fs
left join dim_products as p 
on fs.product_key = p.product_key
group by p.category
order by total_revenue desc


-- 1. The United States has the highest customer base (7,482),followed by Australia (3,591).
-- 2. Male (9,341) and female (9,128) customers are relatively evenly distributed.
-- 3. Accessories have the highest customer reach (15,114), followed by Bikes (9,132) and Clothing (6,852).
-- 4. Bikes have the highest average product cost (949.44), while Accessories have the lowest (13.17).
-- 5. Bikes dominate revenue, contributing 96.46% of total sales, followed by Accessories (2.39%) and Clothing (1.16%).
-- 6. The United States has the highest quantity sold (20,481), followed by Australia (13,346).
-- 7. The top 10 customers each generated revenue between 12,914 and 13,294.