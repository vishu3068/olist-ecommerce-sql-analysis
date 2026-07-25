-- Revenue vs. Order Volume by Product Category
-- ==============================================================
-- Q2: Revenue vs. Order Volume by Product Category
-- Business Question: Which categories drive the most revenue,
-- and are they the same categories driving the most orders?
-- Where does high volume NOT mean high revenue, and vice versa?
-- ===============================================================
select count(order_items.product_id) as order_volume,-- Total number of items sold in this category (order volume)
product_category_name_english,    -- English category name (joined from translation table since
								  -- raw product_category_name is stored in Portuguese)
sum(order_items.price) as revenue,-- Total revenue earned from this category
    -- Average revenue per item = total revenue / total items sold
    -- Recomputed using the aggregate functions directly (not the
    -- aliases above) because MySQL doesn't allow referencing a
    -- column alias from earlier in the same SELECT clause
ROUND(sum(order_items.price) / count(order_items.product_id), 2) AS avg_revenue_per_item
from order_items
join products
on order_items.product_id=products.product_id
join orders
on order_items.order_id=orders.order_id
join product_category_name_translation
on products.product_category_name=product_category_name_translation.product_category_name
where orders.order_status='delivered'-- Only count revenue from orders that were actually delivered
group by product_category_name_english-- Aggregate at the category level
order by revenue desc  -- Show highest-revenue categories first
;