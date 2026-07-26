create database olist_ecommerce;
use olist_ecommerce;

-- customers table
create table customers (
    customer_id varchar(50) primary key,
    customer_unique_id varchar(50),
    customer_zip_code_prefix varchar(10),
    customer_city varchar(100),
    customer_state varchar(10)
);

-- sellers details table
create table sellers(
    seller_id varchar(100),
    seller_zip_code_prefix int,
    seller_city varchar(50),
    seller_state varchar(100),
    primary key(seller_id)
    );
    
-- product category name translation table    
create table product_category_name_translation(
    product_category_name varchar(30) primary key,
    product_category_name_english varchar(10)
    );
    
-- products table
create table products(
    product_id varchar(50),
    product_category_name varchar(100),
    product_name_lenght int,
    product_description_lenght int,
    product_photos_qty int,
    product_weight_g int,
    product_length_cm int,
    product_height_cm int,
    product_width_cm int,
    primary key(product_id)
    );

-- orders table
create table orders (
    order_id varchar(50) primary key,
    customer_id varchar(50),
    order_status varchar(20),
    order_purchase_timestamp datetime,
    order_approved_at datetime,
    order_delivered_carrier_date datetime,
    order_delivered_customer_date datetime,
    order_estimated_delivery_date datetime
);

-- order items table
create table order_items(
    order_id varchar(50),
    order_item_id varchar(50),
    product_id varchar(100),
    seller_id varchar(100),
    shipping_limit_date datetime,
    price decimal(10,2),
    freight_value decimal(10,2),
    primary key(order_id, order_item_id)
    );
    
-- order payments
    create table order_payments(
    order_id varchar(100),
    payment_sequential int,
    payment_type varchar(20),
    payment_installment int,
    payment_value decimal(10,2),
    primary key(order_id, payment_sequential)
    );

-- order review table
create table order_reviews(
    review_id varchar(50),
    order_id varchar(50),
    review_score  int,
    review_comment_title varchar(100),
    review_comment_mssage varchar(100),
    review_creation_date datetime,
    review_answer_timestamp datetime,
    primary key(review_id, order_id)
    );

-- geo location table
create table geo_location(
    geolocation_zip_code_prefix int,
    geolocation_lat decimal(10,10),
    geolocation_lng decimal(10,10),
    geolocation_city varchar(30),
    geolocation_state varchar(10)
    );
    

-- orders -> customers foreign key
ALTER TABLE orders
ADD CONSTRAINT fk_orders_customer
FOREIGN KEY (customer_id) REFERENCES customers(customer_id);


-- order_items -> orders
ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_order
FOREIGN KEY (order_id) REFERENCES orders(order_id);

-- order_items -> seller
ALTER TABLE ORDER_ITEMS
ADD CONSTRAINT fk_order_items_sellers
FOREIGN KEY (seller_id) references sellers(seller_id);

-- order_items -> products
ALTER TABLE ORDER_ITEMS
ADD CONSTRAINT fk_order_items_products
foreign key(product_id) references products(product_id);

-- order_items -> orders
ALTER TABLE ORDER_ITEMS
ADD CONSTRAINT fk_order_items_orders
foreign key(order_id) references orders(order_id);    

-- order_payments -> orders
ALTER TABLE ORDER_PAYMENTS
ADD CONSTRAINT fk_order_payments_orders
foreign key(order_id) references orders(order_id);

-- order_reviews -> orders
ALTER TABLE ORDER_reviews
ADD CONSTRAINT fk_order_reviews_orders
foreign key(order_id) references orders(order_id);

-- products -> product_category_name_translation
ALTER TABLE products
ADD CONSTRAINT fk_products_product_category_name_translation
foreign key(product_category_name) references product_category_name_translation(product_category_name);