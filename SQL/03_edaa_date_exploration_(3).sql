/*====================================================================================================================
 - DATE EXPLORATION
 - Identify the earliest and latest dates.
 - Understand the scope of data and timespan.
======================================================================================================================*/


-- 1. Find date of first and last order.
-- 2. how many years of sale are available?
select min(clean_order_date) as first_order_date, 
max(clean_order_date) as last_order_date,
timestampdiff(month, min(clean_order_date), max(clean_order_date)) as order_range_months,
timestampdiff(year, min(clean_order_date), max(clean_order_date)) as order_range_years
from fact_sales ;and 

-- Key Insights:
-- 1. Sales data spans from December 2010 to January 2014.
-- 2. The dataset covers approximately 36 months across five calendar years.
-- 3. This historical period can be used for monthly and annual sales trend analysis.

-- 3. find the youngest and oldest customer
select 
max(birthdate) as youngest_birthdate,
timestampdiff(year, max(birthdate), curdate()) as youngest_age,
min(birthdate) as oldest_birthdate,
timestampdiff(year, min(birthdate), curdate()) as oldest_age
from dim_customers;


-- Customer birthdates range from 1916 to 1986.
-- Ages calculated using the current date may not represent
-- customer ages during the historical sales period.