
use olist_ecommerce;
-- ============================================================
-- Q5: Review Score vs. Delivery Delay
-- Business Question: Does a late delivery hurt customer 
-- satisfaction? How much does review score vary by delivery status?
-- ============================================================

select 
-- calculated the date diff between actual delivery time and estimated delivery time to know the delivery status
-- then added readable insight using case to define wheather the delivery is early or late or on time using date diff numeric values
-- calculated average review time using grouping the delivery status
    case 
  when datediff(orders.order_delivered_customer_date,orders.order_estimated_delivery_date) <0 
       then 'early'
  when datediff(orders.order_delivered_customer_date,orders.order_estimated_delivery_date) =0
       then 'on time'
  else 'late'
  end as delivery_status,
      avg(review_score) as average_review_score,
      count(*) as order_count
from orders
join order_reviews
on orders.order_id=order_reviews.order_id
group by delivery_status;



