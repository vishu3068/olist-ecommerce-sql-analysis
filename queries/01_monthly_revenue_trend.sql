-- Month-over-Month Revenue Trend
-- ===========================================================
-- Q1: Month-over-Month Revenue Trend
-- Business Question: Is revenue growing, flat, or declining
-- over time? Are there any seasonal patterns or anomalies?
-- ===========================================================
with monthly_revenue AS(
-- calculating monthly revenue
-- revenue= sum of item prices whose order is delivered only 
select DATE_FORMAT(orders.order_purchase_timestamp,'%Y-%m') as month, 
sum(order_items.price) as revenue -- 
from orders
join order_items 
on orders.order_id=order_items.order_id  
where orders.order_status='delivered' 
group by DATE_FORMAT(orders.order_purchase_timestamp,'%Y-%m') 
order by DATE_FORMAT(orders.order_purchase_timestamp,'%Y-%m') asc 
) ,-- creating an temporary table(CTE) as monthly_revenue

 REVENUE_WITH_PREVIOUS_MONTH AS(
 -- calculating previous month revenue
 -- using lag() to read month byb month revenue
select month,
revenue,
LAG(revenue) over (order by month) as previous_revenue
from monthly_revenue), 

table_with_previous_revenue as (
-- final result showing revenue change and percentage of change in revenue
SELECT MONTH,
REVENUE, 
previous_revenue,
revenue-previous_revenue as revenue_change,
ROUND((revenue - previous_revenue) / NULLIF(previous_revenue, 0) * 100, 2) AS growth_pct
from revenue_with_previous_month)


-- adding english readablity abt change in the revenue
SELECT MONTH,
REVENUE, 
previous_revenue,
revenue_change,
growth_pct,
case
when revenue_change is null then 'no previous data'
when revenue_change>0 then 'revenue increased'
when revenue_change<0 then 'revenue decreased'
else 'no changes'
end as change_trend
from table_with_previous_revenue; -- using table_with_previous_revenue we added another column which tell us wheather the revnue increased or decreased in new column called change trend


