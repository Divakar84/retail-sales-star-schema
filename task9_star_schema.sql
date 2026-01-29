create database retail_star_schema;
use retail_star_schema;

create table dim_customer(
customer_key int auto_increment primary key,
customer_id varchar(20),
gender varchar(10),
age int
);

create table dim_product(
product_key int auto_increment primary key,
product_category varchar(50)
);

create table dim_date(
date_key int auto_increment primary key,
order_date date,
year int, 
month int, 
day int
);

create table fact_sales(
sales_key int auto_increment primary key,
transaction_id int,
customer_key int,
product_key int,
date_key int, 
quantity int,
price_per_unit decimal(10,2),
total_amount decimal(10,2),

foreign key (customer_key) references dim_customer(customer_key),
foreign key (product_key) references dim_product(product_key),
foreign key (date_key) references dim_date(date_key)
);

rename table retail_star_schema.retail_sales_dataset to staging_sales;
describe staging_sales;


-- insert data into dimension tables

insert into dim_customer (customer_id, gender, age)
select distinct customer_id , gender, age
from staging_sales;

insert into dim_date (order_date, year, month, day)
select distinct order_date, year(order_date), month (order_date), day(order_date)
from staging_sales;

insert into dim_product (product_category)
select distinct product_category
from staging_sales;

-- insert data into fact table

use retail_star_schema;
insert into fact_sales(
transaction_id,
customer_key,
product_key,
date_key,
quantity,
price_per_unit,
total_amount
)
select 
s.transaction_id,
c.customer_key,
p.product_key,
d.date_key,
s.quantity,
s.price_per_unit,
s.total_amount
from staging_sales s
join dim_customer c on s.customer_id = c.customer_id
join dim_product p on s.product_category = p.product_category
join dim_date d on s.order_date = d.order_date;


 -- creating indexes
 
 create index id_customer on fact_sales(customer_key);
 create index idx_product on fact_sales(product_key);
 create index idx_date on fact_sales(date_key);
 
 
 -- total sales by product category
 
 select p.product_Category, sum(f.total_amount) as total_sales
 from fact_sales f
 join dim_product p on f.product_key = p.product_key
 group by p.product_category;
 
 -- monthly sales
 
 select d.year, d.month, sum(f.total_amount) as monthly_sales
 from fact_sales f
 join dim_date d on f.date_key = d.date_key
 group by d.year, d.month
 order by d.year, d.month;
 
 -- average spend by gender

select c.gender, avg(f.total_amount) as avg_spend
from fact_sales f
join dim_customer c on f.customer_key = c.customer_key
group by c.gender;

select count(*) from staging_sales;
select count(*) from fact_sales;
 
 






































