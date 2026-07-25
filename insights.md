# Olist E-Commerce Business Performance Analysis — Key Insights

## Executive Summary

This analysis examines Olist's Brazilian e-commerce platform across 
five dimensions: revenue growth, product category economics, delivery 
performance, customer retention, and customer satisfaction — using 
SQL queries against ~99,000 orders spanning September 2016 to August 2018.

**The business scaled rapidly through 2017** (from ~₹1.1L to ~₹9.9L 
monthly revenue) before **plateauing in 2018**, suggesting market 
maturity rather than continued organic growth (Q1). Within that revenue, 
**product categories show a clear volume-vs-value divide** — some 
categories (like bed_bath_table) drive high order counts at lower 
margins, while others (like watches_gifts) earn more per item despite 
far fewer sales, pointing to different growth levers for different 
product lines (Q2).

On the operations side, Olist **consistently beats its own delivery 
estimates**, with orders arriving nearly 12 days early on average (Q3). 
Yet this reliability masks a critical weak point: **9.6% of orders 
still arrive late**, and those late deliveries see review scores 
collapse from ~4.3 to just **2.11** — by far the strongest driver of 
customer dissatisfaction found in this analysis (Q5). This operational 
gap likely connects directly to retention: only **3.01% of customers 
ever place a second order** (Q4), and poor delivery experiences are a 
plausible contributor to that churn.

**Bottom line:** Olist's core business model works — customers are 
largely satisfied and deliveries are reliable on average — but two 
compounding issues limit long-term growth: a small but consequential 
share of failed deliveries driving down satisfaction, and a customer 
base that overwhelmingly doesn't return after a first purchase. 
Addressing delivery reliability for the ~9.6% of late orders, and 
building retention programs to convert one-time buyers into repeat 
customers, are the two highest-leverage opportunities identified here.

## Q1: Month-over-Month Revenue Trend

### Business Question
Is the platform's revenue growing, flat, or declining over time? 
Are there seasonal patterns worth flagging to stakeholders?

### Approach
- Calculated total revenue per month using `order_items.price`, 
  joined to `orders` on `order_id`
- Filtered to `order_status = 'delivered'` only, since canceled 
  or unavailable orders shouldn't count as realized revenue
- Used a CTE (`monthly_revenue`) to first aggregate revenue by month
- Used a second CTE with the `LAG()` window function to pull 
  each month's previous value into the same row for comparison
- Calculated both absolute change and percentage growth, with 
  `NULLIF` used to guard against divide-by-zero errors

### Key Findings
- **Launch phase (Sep–Dec 2016):** Revenue was negligible 
  (under ₹1,000/month) — consistent with this being the platform's 
  early pilot period, not representative of normal business activity
- **Growth phase (2017):** Revenue scaled rapidly from ~₹1.1L in 
  Jan 2017 to a peak of ~₹9.88L in Nov 2017 — a 52% month-over-month 
  jump, likely tied to Black Friday/holiday shopping season
- **Post-holiday correction (Dec 2017):** Revenue dropped 26.5%, 
  a common pattern following a seasonal spike
- **Maturity phase (2018):** Revenue plateaued, fluctuating between 
  ₹8.2L–9.8L per month with no clear further growth — suggesting 
  the platform reached a stable, saturated customer base rather 
  than continuing to scale
- **Caveat:** The final month(s) in the dataset (Aug 2018) may 
  represent partial/incomplete data, as the Olist dataset is known 
  to have limited records near its cutoff date — this should not 
  be read as a genuine decline

### Recommendation
Given the plateau in 2018, the business should investigate whether 
this reflects market saturation, increased competition, or a need 
for new customer acquisition strategies — rather than assuming 
continued organic growth.


## Q2: Revenue vs. Order Volume by Product Category

### Business Question
Which product categories generate the most revenue, and are 
these the same categories driving the most order volume? 
Where do high-volume and high-value categories diverge?

### Approach
- Joined `order_items` → `products` → `product_category_name_translation` 
  to get English category names, and → `orders` to filter by delivery status
- Filtered to `order_status = 'delivered'` to count only realized revenue
- Aggregated by category: total order volume (item count), total revenue, 
  and average revenue per item (revenue ÷ volume)
- Sorted by total revenue descending

### Key Findings
- **health_beauty** leads in total revenue (₹12.3L) with strong order 
  volume (9,465 items) — a solid high-volume, high-revenue category
- **bed_bath_table** has the highest order volume of any category 
  (10,953 items) but a comparatively low average revenue per item 
  (₹93.44) — high-volume, lower-margin
- **watches_gifts** shows the opposite pattern: much lower volume 
  (5,859 items) but the highest average revenue per item (₹199.04), 
  earning nearly as much total revenue as bed_bath_table despite 
  ~45% fewer orders
- **cool_stuff** stands out with the lowest volume in the top 10 
  (3,718 items) but ranks 8th in revenue due to high per-item value 
  (₹164.12) — a premium, low-volume category

### Recommendation
Categories like watches_gifts and cool_stuff show strong revenue 
efficiency (high value per item) and could benefit from increased 
marketing/inventory investment to grow volume, since their per-unit 
economics are already favorable. Categories like bed_bath_table, 
while high-volume, may need bundling or upsell strategies to 
increase average order value.




## Q3: Delivery Performance — Actual vs. Estimated Delivery Time

### Business Question
Is Olist over-promising or under-promising delivery times to 
customers? How large is the gap between estimated and actual 
delivery dates?

### Approach
- Calculated the day-gap using `DATEDIFF(order_estimated_delivery_date, 
  order_delivered_customer_date)` for all orders with a valid 
  delivery date
- Excluded orders with NULL or invalid ('0000-00-00') delivery 
  dates, which represent canceled/undelivered orders
- Computed average, minimum (worst late delivery), and maximum 
  (best early delivery) day-gaps
- Validated the average wasn't skewed by extreme outliers by 
  counting orders more than 30 days late or 60 days early

### Key Findings
- On average, orders arrive **11.88 days earlier** than the 
  estimated delivery date — Olist appears to set conservative, 
  padded delivery estimates
- Extreme outliers are rare: only **345 orders (0.36%)** were 
  more than 30 days late, and just **34 orders (0.04%)** were 
  more than 60 days early out of 96,476 total delivered orders
- The worst single late delivery was 188 days; the best early 
  delivery was 147 days — both isolated edge cases, not 
  representative of typical performance

### Recommendation
While consistently beating delivery estimates builds customer 
trust, an average gap of nearly 12 days suggests Olist's estimated 
delivery windows may be overly conservative. Tightening these 
estimates (e.g., using real logistics data to set more accurate 
promises) could improve conversion rates for time-sensitive 
buyers without materially increasing late-delivery risk, given 
how rare genuine delays are.


## Q4: Repeat Purchase Rate

### Business Question
What percentage of customers placed more than one order? 
This measures customer retention and loyalty.

### Approach
- Used `customer_unique_id` (not `customer_id`, which is generated 
  fresh per order) to correctly identify the same person across 
  multiple purchases
- Counted total orders per unique customer
- Calculated the percentage of customers with more than one order 
  out of all unique customers

### Key Findings
- Out of **99,441 unique customers**, only **2,997 (3.01%)** 
  placed more than one order
- The overwhelming majority — nearly **97%** — of customers 
  are one-time buyers

### Recommendation
A 3% repeat rate is very low for an e-commerce platform and 
signals a significant retention gap. Olist should investigate 
post-purchase engagement strategies — such as email remarketing, 
loyalty incentives, or personalized product recommendations — 
to convert more first-time buyers into repeat customers. Given 
that acquiring a new customer is typically more expensive than 
retaining an existing one, even a small improvement in repeat 
rate could meaningfully improve overall profitability.



## Q5: Review Score vs. Delivery Delay

### Business Question
Does a late delivery actually hurt customer satisfaction? How 
much does review score differ between early, on-time, and late 
deliveries?

### Approach
- Calculated delivery status using `DATEDIFF(order_delivered_customer_date, 
  order_estimated_delivery_date)`: negative = early, zero = on time, 
  positive = late
- Joined `orders` to `order_reviews` on `order_id`
- Grouped by delivery status and calculated average review score 
  and order count per group

### Key Findings
- **Early deliveries** (88,657 orders, 91.9% of all orders): 
  average review score of **4.29** — customers are happy when 
  orders beat expectations
- **On-time deliveries** (1,291 orders, 1.3%): average review 
  score of **4.03** — still solid, though slightly lower than early
- **Late deliveries** (9,275 orders, 9.6%): average review score 
  drops sharply to **2.11** — nearly half of the early-delivery score
- This is not a rare edge case — nearly **1 in 10 orders** arrive 
  late, and those orders are responsible for the vast majority 
  of negative customer sentiment

### Recommendation
Late delivery is the single strongest driver of poor customer 
satisfaction identified in this analysis. Combined with the Q3 
finding that Olist's delivery estimates are already generously 
padded (avg. 11.88 days early), this suggests the issue isn't 
overly aggressive promises — it's operational failures in the 
~9.6% of orders that still miss even a conservative estimate. 
Prioritizing logistics improvements or seller/carrier accountability 
for this subset of orders could meaningfully improve overall 
review scores and customer retention (which ties back to the 
low 3.01% repeat purchase rate found in Q4).