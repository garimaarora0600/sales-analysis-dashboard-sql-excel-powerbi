-- ============================================================================
-- DATA VALIDATION
-- Objective:
-- Identify invalid, missing, duplicate or inconsistent records in the 
-- sales dataset before analysis.
-- ============================================================================ 
-- 1. CHECK TOTAL RECORD COUNT
select count(*) as total_rows
from fact_sales;

-- 2. CHECK NULL VALUES
select *
from fact_sales
where order_number is null
	or product_key is null
    or customer_key is null
    or clean_order_date is null
    or sales_amount is null;
    
-- 3. CHECK INVALID DATES
select *
from fact_sales
where clean_order_date is null ;
-- Observation:
-- Some records contain invalid or blank clean_order_date values. 

select *
from fact_sales
where shipping_date is null ;

select *
from fact_sales
where clean_due_date is null;

-- 4. CHECK DUPLICATE ORDERS
select order_number,product_key, count(1) as duplicate_orders
from fact_sales
group by order_number,product_key
having count(*)>1;

-- No duplicate order_number and product_key combinations found.

-- 5. CHECK NEGATIVE VALUES
select *
from fact_sales
where sales_amount < 0 
	or quantity < 0
    or price < 0;

SELECT
    SUM(sales_amount < 0) AS negative_sales,
    SUM(sales_amount = 0) AS zero_sales,
    SUM(quantity < 0) AS negative_quantity,
    SUM(quantity = 0) AS zero_quantity,
    SUM(price < 0) AS negative_price,
    SUM(price = 0) AS zero_price
FROM fact_sales;
-- No negative or zero values found in sales_amount, quantity or price.

-- 6. DATA INCONSISTENCY
SELECT 
sum(clean_ship_date < clean_order_date) as ship_before_order,
sum(clean_due_date < clean_order_date) as due_before_order,
sum(clean_due_date < clean_ship_date) as due_before_shipping
from fact_sales
where clean_order_date is not null ;

-- 9. VALIDATE DATE CONVERSION

SELECT *
FROM fact_sales
WHERE clean_clean_order_date IS NULL
   OR clean_ship_date IS NULL
   OR clean_clean_due_date IS NULL;
   
/*
Data validation completed.
No duplicate order-product combinations,
negative or zero values, or invalid date sequences found.
19 missing order dates retained for overall sales analysis
and excluded from date-based analysis.
*/