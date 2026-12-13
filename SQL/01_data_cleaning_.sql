-- =========================================================
-- DATA CLEANING
-- Objective:
-- Prepare clean sales data for analysis by removing
-- invalid or inconsistent records.
-- =========================================================

-- 1. Date format validation
SELECT
    COUNT(*) AS total_records,
    SUM(
        CASE WHEN order_date LIKE '%-%'
        THEN 1 ELSE 0 END
    ) AS hyphen_dates,

    SUM(
        CASE WHEN order_date LIKE '%/%'
        THEN 1 ELSE 0 END
    ) AS slash_dates,

    SUM(
        CASE WHEN order_date IS NULL
             OR TRIM(order_date) = ''
        THEN 1 ELSE 0 END
    ) AS blank_dates
FROM fact_sales;

-- Found 60,398 hyphen-formatted dates and 19 blank order dates.

-- 2. DATE CONVERSION - CREATING CLEAN DATE COLUMNS
ALTER TABLE fact_sales
ADD COLUMN clean_order_date DATE,
ADD COLUMN clean_ship_date DATE,
ADD COLUMN clean_due_date DATE;


SET SQL_SAFE_UPDATES =0;
UPDATE fact_sales
SET
clean_order_date = 
CASE 
WHEN order_date LIKE '%/%' THEN STR_TO_DATE(order_date, '%Y/%m/%d')
WHEN order_date LIKE '%-%' THEN STR_TO_DATE(order_date, '%Y-%m-%d')
ELSE NULL
END,
clean_ship_date = 
CASE 
WHEN shipping_date LIKE '%/%' THEN STR_TO_DATE(shipping_date, '%Y/%m/%d')
WHEN shipping_date LIKE '%-%' THEN STR_TO_DATE(shipping_date, '%Y-%m-%d')
ELSE NULL
END,
clean_due_date = 
CASE 
WHEN due_date LIKE '%/%' THEN STR_TO_DATE(due_date, '%Y/%m/%d')
WHEN due_date LIKE '%-%' THEN STR_TO_DATE(due_date, '%Y-%m-%d')
ELSE NULL
END;
SET SQL_SAFE_UPDATES =1;

-- Notes:
-- Original date columns were stored as TEXT datatype.
-- Standardized DATE columns were created to support:
-- i. Time-series analysis
-- ii. Monthly and quarterly trend analysis
-- iii. Delivery performance analysis

-- 3. MISSING DATE VALIDATION 
SELECT
    COUNT(*) AS total_rows,
    SUM(clean_order_date IS NULL) AS missing_order_dates,
    SUM(clean_ship_date IS NULL) AS missing_shipping_dates,
    SUM(clean_due_date IS NULL) AS missing_due_dates
FROM fact_sales;
-- Found 19 NULL order dates; shipping and due dates had no missing values.

-- 4. IMPACT OF MISSING ORDER DATES
SELECT
    COUNT(*) AS affected_rows,
    SUM(sales_amount) AS affected_revenue,
    SUM(quantity) AS affected_quantity,
    COUNT(DISTINCT order_number) AS affected_orders
FROM fact_sales
WHERE clean_order_date IS NULL;

--  19 rows across 15 orders accounted for $4,992 revenue and 19 units sold.

-- 5. INSPECT RECORDS WITH MISSING ORDER DATES
select 
order_number,clean_order_date,
clean_ship_date, clean_due_date, sales_amount, quantity
from fact_sales
where clean_order_date is null;
-- Shipping and due dates were available, but missing order dates were not imputed.


--  CREATING DERIVED METRICS
-- adding column delivery days 
ALTER TABLE fact_sales
ADD COLUMN processing_days INT, 
ADD COLUMN expected_delivery_days INT,
ADD COLUMN transit_days INT;

-- processing_days = how long company took to ship the order
-- expected_delivery_days = promised delivery window
-- transit_days = transit/logistic time = due_date- shipping date
-- UPDATE fact_sales
-- SET processing_days = 
-- DATEDIFF(clean_ship_date, clean_order_date),
-- expected_delivery_days = 
-- DATEDIFF(clean_due_date, clean_order_date),
--  transit_days = 
--  DATEDIFF(clean_due_date, clean_ship_date);
 