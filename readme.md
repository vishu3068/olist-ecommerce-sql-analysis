# Olist E-Commerce Business Performance Analysis

## Overview
SQL analysis of Olist's Brazilian e-commerce dataset, answering 
5 real business questions using MySQL — covering revenue trends, 
customer behavior, delivery performance, and seller performance.

## Tech Stack
- MySQL 8.0
- Techniques: 
## SQL Skills Demonstrated
- INNER JOIN
- Common Table Expressions (CTEs)
- Window Functions (LAG)
- Aggregate Functions
- CASE WHEN
- GROUP BY & HAVING
- Date Functions (DATEDIFF, DATE_FORMAT)
- Business KPI Calculations
- joins across 9 relational tables
- data validation & cleaning

## Project Structure
- `schema/` — table definitions and relationships
- `queries/` — one .sql file per business question
- `insights.md` — detailed findings and business recommendations


## How to Run

1. Run `schema/create_tables.sql`
2. Run `schema/inserting csv into tables.sql`
3. Execute the SQL files in the `queries/` folder in order.

## Business Questions

1. How did revenue change month over month?
2. Which product categories generated the most revenue?
3. How efficient was delivery performance?
4. What percentage of customers were repeat customers?
5. How does delivery delay affect review scores?


## Key Highlights
- Revenue grew significantly during 2017 before plateauing in 2018 
  — see insights.md Q1 for full breakdown
- Uncovered a volume-vs-value mismatch across product categories: 
  some categories drive high order counts but lower revenue per item, 
  while others (e.g. watches_gifts) earn more per item despite far 
  fewer orders — see insights.md Q2
- Revenue grew significantly during 2017 before plateauing in 2018 
  — see insights.md Q1 for full breakdown
- Uncovered a volume-vs-value mismatch across product categories: 
  some categories drive high order counts but lower revenue per item, 
  while others (e.g. watches_gifts) earn more per item despite far 
  fewer orders — see insights.md Q2
- Deliveries arrive nearly 12 days early on average, suggesting 
  Olist's delivery estimates are overly conservative — with fewer 
  than 0.4% of orders showing genuinely extreme delays — see 
  insights.md Q3
  - Only 3.01% of customers made a repeat purchase — a significant 
  retention gap worth addressing — see insights.md Q4
  - Late deliveries (9.6% of orders) see review scores collapse 
  from ~4.3 to 2.11 — the single strongest driver of poor 
  customer satisfaction found in this analysis — see insights.md Q5


## Project Outcome
This analysis uncovered two high-leverage business insights: a small 
but consequential 9.6% of orders arrive late and see review scores 
collapse from ~4.3 to 2.11, and the platform retains only 3.01% of 
customers as repeat buyers — together pointing to delivery reliability 
and post-purchase engagement as the top priorities for sustained growth.

## Contact
**Vishwanth Chamakura**
- LinkedIn: [linkedin.com/in/vishwanth-chamakura](https://www.linkedin.com/in/vishwanth-chamakura)
- Email: chamakuravishwanth@gmail.com
- GitHub: [github.com/vishu3068](https://github.com/vishu3068)