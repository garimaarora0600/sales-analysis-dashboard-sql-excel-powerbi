-- ===================================================================================
-- CHANGE OVER TREND ANALYSIS
-- to analyze how our business has been doing over the years, over the time
 -- =======================================================================================
 -- ANALYZE PERFORMACE OVER THE TIME
 -- 1.CHANGE OVER THE YEARS 
 -- we can analyze following from the result 
 -- i.) is the revenue increasing or decreasing over time like what is the best year or worst year
 -- ii.) are we gaining customers over the time
 -- iii.) giving high level long term view over data
 select 
 year(clean_order_date) as order_year, 
 sum(sales_amount) as total_sales,
 sum(quantity) as total_quantity,
 count(distinct customer_key) as total_customers
 from fact_sales
 where clean_order_date is not null 
 group by year(clean_order_date)
 order by order_year;
 
 -- INSIGHTS:-
-- 1. Sales peaked in 2013.
-- 2. 2010 and 2014 contain partial-year data and are not
--    directly comparable with complete calendar years.
-- 3. The number of purchasing customers increased substantially
--    through 2013.
-- 4. Further analysis is required to distinguish new customers
--    from returning customers.
 
 
 -- 2. CHANGE OVER THE MONTHS
 -- Yearly analysis tells us revenue declined, but it doesn't tell us when the decline happened.
 -- result - Through this, we get detailed insight to discover seasonality in our data. 
select 
 date_format(clean_order_date,'%Y-%m') as month_year,
 sum(sales_amount) as total_sales,
 sum(quantity) as total_quantity,
 count(distinct customer_key) as total_customers
 from fact_sales
 where clean_order_date is not null 
 group by date_format(clean_order_date,'%Y-%m') 
 order by month_year;
 
 -- Month wise sales insights:-
 -- i. sales showed fluctuations and partial decline during 2012 compared to 2011.
 -- ii. strong growth in sales, quantity, and customers was observed throughout 2013.
 -- iii. peak monthly sales were achieved in Dec-2013.
 -- iv. Higher sales performance was observed during Q4 months (Oct-Dec)
 -- v. Jan-2014 data appears incomplete due to unusually low sales values.
 
 -- 3. QUARTER-WISE TREND
 -- Monthly data can fluctuate considerably. Quarterly aggregation helps us understand broader performance patterns.
 with cte as 
( select *, quarter(clean_order_date) as order_quarter
 from fact_sales
 where clean_order_date is not null
 )
 
 select 
 year(clean_order_date) as order_year, order_quarter,
 sum(sales_amount) as total_sales,
 count(distinct customer_key) as total_customer,
 sum(quantity) as total_quantity
 from cte
 group by year(clean_order_date),order_quarter
 order by order_year,order_quarter;
 
 -- Quarter-wise Insights:
-- • Q4 recorded the highest sales across most years, indicating strong seasonal demand.
-- • Sales declined during early 2012 compared to 2011 but recovered in later quarters.
-- • Significant business growth was observed across all quarters in 2013.
-- • Customer count and quantity sold increased substantially during 2013.
-- • Overall business performance showed strong upward momentum after 2012.


-- 4. YEAR-OVER-YEAR (YOY) GROWTH 
with total_sales_year_wise as 
(select year(clean_order_date) as order_year, sum(sales_amount) as total_sales
from fact_sales
where clean_order_date is not null
group by year(clean_order_date)
),
total_prev_sales as 
(select *,
lag(total_sales,1) over(order by order_year) as prev_sales
from total_sales_year_wise)

select order_year, round((total_sales - prev_sales) * 100 / prev_sales, 2) as YOY
from total_prev_sales;

-- Year-over-Year Insights:
-- 1. 2011 shows unusually high growth because 2010 contains
--    only partial-year data.
-- 2. Revenue declined by approximately 17.43% in 2012.
-- 3. Revenue increased by approximately 179.77% in 2013.
-- 4. 2014 shows an unusually high decline because the dataset
--    contains only January data.
-- 5. 2011 and 2014 growth rates are not suitable for direct
--    full-year performance comparisons.


-- ========================================================================
-- CUMULATIVE ANALYSIS
--  AGGREGATING THE DATA PROGRESSIVELY OVER TIME 
-- ========================================================================
-- running total sales by year
-- moving average sales by month


select order_year,
new_customers,
sum(new_customers) over(order by order_year) as cumulative_unique_customers
from first_purchase_year 
order by order_year;

-- 1. TOTAL SALES PER YEAR AND RUNNING TOTAL OF SALES OVER TIME
with total_year_sales as 
(select 
year(clean_order_date) as order_Year, 
sum(sales_amount) as total_sales,
count(distinct customer_key) as total_customers,
sum(quantity) as total_quantity
from fact_sales
where clean_order_date is not null
group by year(clean_order_date)
),
first_purchase as 
(select customer_key,
min(clean_order_date) as first_purchase_date
from fact_sales
where clean_order_date is not null
group by customer_key),
new_customers_yearly as 
(select year(first_purchase_date) as order_year,
count(distinct customer_key) as new_customers
from first_purchase
group by year(first_purchase_date))

select s.order_year, s.total_sales,
sum(s.total_sales) over(order by order_year) as cumulative_sales,
n.new_customers,
sum(n.new_customers) over(order by order_year) as cumulative_unique_customers,
s.total_quantity,
sum(s.total_quantity) over(order by order_year) as cumulative_quantity
from total_year_sales as s 
left join new_customers_yearly as n 
on s.order_year = n.order_year
order by s.order_year;

-- Cumulative Analysis Insights:
-- • Cumulative sales increased significantly over time, especially during 2013.
-- • Customer and quantity growth accelerated rapidly after 2012.
-- • 2013 contributed the largest share to overall business growth.
-- • 2014 values appear incomplete due to partial-year data.
