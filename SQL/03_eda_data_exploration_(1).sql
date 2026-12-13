/*====================================================================================================================
 DATA EXPLORATION
======================================================================================================================*/

-- 1. explore all objects in the database
select table_name, table_type
from information_schema.tables
where table_schema = database();

-- 2. explore all columns in database
select column_name, data_type, is_nullable, column_key
from information_schema.columns
where table_name = 'dim_customers' or table_name='dim_products' or table_name ='fact_sales'

