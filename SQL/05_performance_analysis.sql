-- ================================================================================================================================================
-- PERFORMANCE ANALYSIS
-- How has each product performed over the years, and is its revenue improving or declining compared with its own historical performance?
-- ================================================================================================================================================

-- 1. Analyze the yearly performance of products by comparing each product's sales to both its average sales performance and the previous year's sales.
with product_yearly_sales as (
select year(fs.clean_order_date) as order_year ,
p.product_key,p.product_name, 
sum(fs.sales_amount) as current_sales
from fact_sales as fs
left join dim_products as p
on fs.product_key = p.product_key
where clean_order_date is not null
group by year(clean_order_date), p.product_key,p.product_name
),
product_performance as (
select *, 
avg(current_sales) over(partition by product_key) as avg_sales,
lag(current_sales) over(partition by product_key order by order_year) as prev_year_sales,
lag(order_year) over(partition by product_key order by order_year) as prev_order_year
from product_yearly_sales
)

-- YEAR-OVER-YEAR ANALYSIS
select 
order_year, 
product_key, 
product_name, 
current_sales,
round(avg_sales ,2)as avg_sales,
round(current_sales - avg_sales,2) as diff_avg,
case 
    when current_sales > avg_sales then 'Above average'
    when current_sales < avg_sales then 'Below average'
    else 'Average'
end as avg_change,
case
when prev_order_year = order_year - 1 then prev_year_sales 
else null 
end as prev_year_sales,
case
when prev_order_year = order_year -1 then current_sales - prev_year_sales 
else null
end as diff_py,
case 
-- there is no earlier record for this product or the previous record is not from immediatelt preceding calender year
when prev_order_year is null or prev_order_year <> order_year -1 then 'No previous year comparison'
	when current_sales > prev_year_sales then 'Increase'
    when current_sales < prev_year_sales then 'Decrease'
    else 'No Change'
end as py_change
from product_performance
order by product_name, product_key, order_year;



-- Insights:
-- • Several products showed significant YoY growth during 2013.
-- • Some products consistently performed above their historical average sales.
-- • Product performance varied across years, indicating changing customer demand trends.
-- • Multiple products showed declining sales compared to previous years, highlighting potential business risks.