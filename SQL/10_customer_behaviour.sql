-- ===================================================================================================================================
-- CUSTOMER BEHAVIOR ANALYSIS
-- Understand how customers purchase, whether they return, how frequently they buy, and which customers may be becoming inactive
-- ===================================================================================================================================

-- 1. ONE-TIME VS REPEAT CUSTOMERS
-- i. How many customers have placed only one order?
-- ii. How many customers have placed more than one order?
-- iii. What percentage of purchasing customers are one-time customers versus repeat customers?
-- iv. Which group (one-time or repeat customers) contributes more to total revenue?

create view customer_order_summary as
(select customer_key, count(distinct order_number) as total_orders,
min(clean_order_date) as first_order_date,
max(clean_order_date) as last_order_date,
sum(sales_amount) as total_amt
from fact_sales
where clean_order_date is not null
group by customer_key);
with total_oneTime_repeat_customers as 
(select  
count(distinct case when total_orders =1 then customer_key end)  as one_time_customers,
count(distinct case when total_orders >1 then customer_key end)  as repeat_customers,
sum(case when total_orders =1 then total_amt end) as one_time_cus_revenue,
sum(case when total_orders >1 then total_amt end)  as repeat_cus_revenue,
count(customer_key) as total_purchasing_customers,
sum(total_amt) as overall_amount
from customer_order_summary)


select 
round(one_time_customers*100/total_purchasing_customers,2) as one_time_percentage,
round(repeat_customers*100/total_purchasing_customers,2) as repeat_percentage,
round(one_time_cus_revenue*100/overall_amount,2) as one_time_revenue_percentage,
round(repeat_cus_revenue*100/overall_amount,2) as repeat_revenue_percentage
from total_oneTime_repeat_customers;

-- KEY FINDINGS:
-- 1. One-time customers account for 62.86% of the purchasing customer base, indicating an opportunity to improve repeat purchasing.
-- 2. Repeat customers represent only 37.14% of purchasing customers but contribute 77.02% of total revenue.
-- 3. Repeat customers are a major revenue contributor, highlighting the importance of customer retention and repeat-purchase strategies.
-- 4. The business could explore targeted follow-up campaigns, loyalty initiatives and relevant product recommendations to encourage one-time customers to make additional purchases.


-- 2. PURCHASE FREQUENCY ANALYSIS
-- i. How many orders does an avg customer place?
-- ii. Which customers have placed the highest number of orders?
-- iii. What is the average number of days between purchases for each customer who has placed multiple orders?
-- iv. Which customers have the shortest and longest gaps between consecutive purchases?

-- i. 
select round(sum(total_orders)/count(customer_key), 2) as avg_orders_per_customer
FROM customer_order_summary;

-- Key findings:
-- "On average, each purchasing customer placed 1.5 orders during the available historical period." 

-- ii. 
select cos.customer_key, concat(c.first_name,' ',c.last_name) as customer_name,
cos.total_orders, cos.total_amt
from customer_order_summary as cos
inner join dim_customers as c 
on cos.customer_key = c.customer_key
order by total_orders desc;

-- iii.
create view prev_orders as 
(select *,
lag(clean_order_date, 1) over(partition by customer_key order by clean_order_date) as prev_order_date,
datediff(clean_order_date,
lag(clean_order_date, 1) over(partition by customer_key order by clean_order_date)
) as days_since_prev_order
from (
	select distinct customer_key, order_number, clean_order_date 
	from fact_sales
	where clean_order_date is not null) a
) ;

select customer_key,
order_number, 
clean_order_date,
prev_order_date,
round(avg(days_since_prev_order) over(partition by customer_key),2) as avg_gap
from prev_orders;

-- iv. 
select customer_key, 
count(days_since_prev_order) as total_purchase_intervals,
min(days_since_prev_order) as shortest_gap,
max(days_since_prev_order) as longest_gap,
round(avg(days_since_prev_order),2) as avg_gap
from prev_orders
group by customer_key;
-- having total_purchase_intervals>1
 
 
 /*
KEY FINDINGS :
1. Identified average orders placed per purchasing customer.
2. Identified customers with the highest purchase frequency.
3. Analysed average days between consecutive customer purchases.
4. Identified customers with the shortest and longest purchase gaps.
5. Observed variations in purchasing intervals across customers.

BUSINESS RECOMMENDATION:
Use purchase frequency and interval analysis to identify frequent
purchasers, improve customer engagement and explore targeted
re-engagement campaigns for customers with longer purchase gaps.
*/

-- 3. CUSTOMER RETENTION ANALYSIS
-- i.How many customers made their first recorded purchase in each year?
create view total_customers as 
(select year(first_order_date) as first_purchase_year, count(customer_key) as total_new_customers_per_year
from customer_order_summary 
group by year(first_order_date)
order by year(first_order_date));

-- ii. Of the customers acquired in each year, how many returned and made another purchase?

with cus_repeat_orders as 
(select customer_key,first_order_date, total_orders
from customer_order_summary
where total_orders>1)
 
select year(cro.first_order_date) as order_year, count(distinct cro.customer_key) as repeat_customers 
from cus_repeat_orders as cro 
inner join fact_sales as fs 
on cro.customer_key = fs.customer_key
group by year(cro.first_order_date)
order by order_year;

-- iii. What percentage of customers from each acquisition year made a purchase in the following year?
with customer_orders as 
(select  cos.customer_key, 
year(cos.first_order_date) as first_purchase_year, 
year(fs.clean_order_date) as order_year, 
fs.order_number
from customer_order_summary as cos 
inner join fact_sales as fs 
on cos.customer_key = fs.customer_key 
where fs.clean_order_date is not null)
, retained_customers as 
(select first_purchase_year,
count(distinct customer_key) as returned_customers 
from customer_orders
where order_year = first_purchase_year+1
group by first_purchase_year)

select tc.first_purchase_year,
tc.total_new_customers_per_year,
coalesce(rc.returned_customers,0) as returned_customers,
round(coalesce(rc.returned_customers,0)*100.0/tc.total_new_customers_per_year,2) as retention_percentage
from total_customers as tc 
left join retained_customers as rc 
on tc.first_purchase_year = rc.first_purchase_year
order by tc.first_purchase_year;

-- iv. Which acquisition year has the highest customer retention rate?
/*
KEY FINDINGS – CUSTOMER RETENTION ANALYSIS

1. Customer acquisition peaked in 2013, with 12,521 new customers.
2. The 2012 acquisition cohort had the highest following-year
   retention rate at 91.41%.
3. Only 1.35% of the 2011 acquisition cohort returned in 2012.
4. 2013 retention is based on partial 2014 data and should be
   interpreted cautiously.

BUSINESS RECOMMENDATION:
Analyse differences in customer purchasing behaviour across
acquisition cohorts and explore strategies to improve repeat
purchases and customer retention.
*/

-- 4. CUSTOMER INACTIVITY ANALYSIS
-- i. How many customers have not made purchase in last 12 months of the available dataset?

with active_inactive_customers_12_month as 
(select customer_key,last_order_date , total_amt,
case when date_sub(
(select max(clean_order_date) from fact_sales),
interval 12 month) >= last_order_date then 'Potentially Inactive'
else 'Active'
end as active_inactive_flag
from customer_order_summary )

select active_inactive_flag, count(1) as flag_customer,
sum(total_amt) as total_revenue
from active_inactive_customers_12_month
group by active_inactive_flag;

-- ii. How many customers have not made a purchase in the last 6 months?
with active_inactive_customers_6_month as 
(select customer_key,last_order_date , total_amt,
case when date_sub(
(select max(clean_order_date) from fact_sales),
interval 6 month) >= last_order_date then 'Potentially Inactive'
else 'Active'
end as active_inactive_flag
from customer_order_summary )

select active_inactive_flag, count(1) as flag_customer,
sum(total_amt) as total_revenue
from active_inactive_customers_6_month
group by active_inactive_flag;

/*
KEY FINDINGS – CUSTOMER INACTIVITY ANALYSIS

1. 8,435 customers were potentially inactive under the 6-month threshold.
2. 897 customers were potentially inactive under the 12-month threshold.
3. The 12-month inactive customer group had generated approximately
   $2.41 million in historical revenue.
4. The 6-month threshold identifies a broader group of customers
   for earlier re-engagement opportunities.

BUSINESS RECOMMENDATION:
Prioritise customers based on inactivity duration and historical
revenue to identify suitable customer re-engagement opportunities.
*/


-- 5. PRODUCT BASKET ANALYSIS
-- Which products are commonly purchased together in the same order? 
CREATE INDEX idx_fact_order_product 
ON fact_sales (order_number, product_key);

with order_products as (
select distinct order_number, product_key 
from fact_sales
where clean_order_date is not null),
top_product_combinations as 
(select a.product_key as product1, b.product_key as product2, count(*) as order_numbers
from order_products a 
inner join order_products b 
on a.order_number = b.order_number 
and a.product_key < b.product_key
group by a.product_key, b.product_key
order by order_numbers desc
limit 10
)
select p1.product_name as p1_name, 
p2.product_name as p2_name, 
tp.order_numbers
from top_product_combinations as tp 
inner join dim_products as p1 on tp.product1 = p1.product_key
inner join dim_products as p2 on tp.product2 = p2.product_key
order by tp.order_numbers desc

/*
KEY FINDINGS – PRODUCT BASKET ANALYSIS
1. Mountain Bottle Cage and Water Bottle - 30 oz. formed the most frequent product combination, appearing in 1,692 orders.
2. Bottle cages and water bottles featured prominently among the top product combinations.
3. Tyres and their corresponding tubes were frequently purchased together across mountain, road and touring categories.
4. Patch Kits also appeared alongside different tyre tubes, highlighting potential maintenance-product bundling opportunities.

BUSINESS RECOMMENDATION:
Explore complementary product bundles and cross-selling opportunities using frequently co-purchased products.
*/
