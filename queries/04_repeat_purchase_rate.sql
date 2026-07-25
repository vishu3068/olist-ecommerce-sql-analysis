-- Repeat Purchase Rate
-- ============================================================
-- Q4: Repeat Purchase Rate
-- Business Question: What percentage of customers placed more
-- than one order? Measures customer retention/loyalty.
-- ============================================================

with repeat_customers as(
-- here, calculated the repeat customer using orders and customers table by joining 2 tables on customer id and got 
-- customers unique id and no of orders placed by that customer
-- used customer unique id over customer id because everytime the order is placed the customer id is newly generated
select 
    customer_unique_id,
    count(order_id) as orders_count
from orders
join customers
on orders.customer_id=customers.customer_id
group by customer_unique_id
having count(order_id)>1),

total_customers as(
-- counted the total number of customers and created total customers cte
select count(customer_unique_id) as total_customers
from customers)


-- calculated the percentage of retention 
select count(*) as repeat_customers,
MAX(total_customers) AS total_customers,
ROUND(COUNT(*) * 100.0 / MAX(total_customers), 2) AS repeat_percentage_rate
from repeat_customers
join total_customers;
