use cleaning_project_1;

create table orders_raw(
    order_id varchar(20),
    customer_name varchar(50),
    email varchar(50),
    city varchar(50),   
    order_date varchar(50),
    amount varchar(20)
);

select * from orders_raw;

create table orders_cleaned as
select * from orders_raw;

select * from orders_cleaned;
    