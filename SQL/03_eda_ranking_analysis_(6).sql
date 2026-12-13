/*====================================================================================================================
 - RANKING ANALYSIS
 - Order the values of dimensions by measure.
 - Top N Performers | Bottom N Performers.
======================================================================================================================*/
 -- 1. Which five products generate the highest revenue.
 select fs.product_key, p.product_name,
 sum(fs.sales_amount) as total_revenue
 from fact_sales as fs
 left join dim_products as p
 on fs.product_key = p.product_key
 group by fs.product_key, p.product_name
 order by total_revenue desc
 limit 5;
 -- 2. 5 worse performing products in term of sales
 select fs.product_key, p.product_name,
 sum(fs.sales_amount) as total_revenue
 from fact_sales as fs
 left join dim_products as p
 on fs.product_key = p.product_key
 group by fs.product_key, p.product_name
 order by total_revenue 
 limit 5;
 
 -- 3 . top 10 customers who have generated the highest revenue
 select c.customer_key, 
 concat(c.first_name,' ', c.last_name) as customer_name,
 sum(fs.sales_amount) as total_revenue
 from fact_sales as fs
 left join dim_customers as c
 on fs.customer_key = c.customer_key
 group by c.customer_key, c.first_name, c.last_name
 order by total_revenue desc
 limit 10;
 
 
 -- 4. The 3 purchasing customers with the fewest orders placed
 select c.customer_key, 
 concat(c.first_name,' ', c.last_name) as customer_name,
 count(distinct fs.order_number) as total_orders
 from fact_sales as fs
 left join dim_customers as c
 on  c.customer_key = fs.customer_key 
 group by c.customer_key, c.first_name, c.last_name
 order by total_orders
 limit 3;
 -- Key Business Insights:
-- 1. Mountain-200 variants dominate the top five products by revenue.
-- 2. Racing Socks variants are among the lowest-revenue products.
-- 3. The top 10 customers have relatively similar revenue contributions.
-- 4. Some purchasing customers have placed only one recorded order.
-- 5. Revenue ranking alone does not establish product profitability
--    or customer loyalty; quantity, margins and purchase frequency
--    require further investigation.