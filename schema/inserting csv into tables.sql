use olist_ecommerce;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\olist_customers_dataset.csv"
into table customers
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\olist_geolocation_dataset.csv"
into table geo_location
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\olist_order_items_dataset.csv"
into table order_items
fields terminated by','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\olist_order_payments_dataset.csv"
into table order_payments
fields terminated by','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\olist_order_reviews_dataset.csv"
into table order_reviews
fields terminated by','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\olist_orders_dataset.csv"
into table orders
fields terminated by','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\olist_products_dataset.csv"
into table products
fields terminated by','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\olist_sellers_dataset.csv"
into table sellers
fields terminated by','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

load data local infile "D:\\Data_analyst_journey2026\\sql projects\\olist-ecommerce-analysis _project\\datasets\\product_category_name_translation.csv"
into table product_category_name_translation
fields terminated by','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from product_category_name_translation;