use cleaning_project_1;

-- Query 1. Detect duplicate records

select customer_name,email,city,order_date,amount,count(*) as duplicate_records
from orders_cleaned
group by customer_name,email,city,order_date,amount
having count(*)>1;

-- Query 2. Remove duplicate records

 delete from orders_cleaned
 where order_id not in(
select order_id from(
    select min(order_id) as order_id
    from orders_cleaned
    group by customer_name,email,city,order_date,amount

)as tmp
 );

 -- Query 3. Find null queries
 select *
 from orders_cleaned
 where email is null ;

 
 -- fill null emails with "unknown@email.com"
 -- Query 4.Replace missing emails

 update orders_cleaned
 set email="unknown@gmail.com"
 where email is null;

--  Query 5 Detect invalid email addresses

select *
from orders_cleaned
where email not like '%@%.%';

-- Query 6. Fix invalid email addresses

update orders_cleaned
set email="rohit@gmail.com"
where order_id=10;


-- Query 7. Fix Extra spaces in customer name

update orders_cleaned
set customer_name=trim(customer_name)

-- Query 8. Fix city spelling mistkake

update orders_cleaned
set city="Mumbai"
where city="Mum bai";

-- Query 9. Remove extra spaces in city column

update orders_cleaned
set city=trim(city);

-- Query 10 Fix Date format(yyyy-mm-dd)

update orders_cleaned
set order_date=str_to_date(order_date,'%Y-%d-%m')
where order_date regexp '^[0-9]{4}-';

-- Query 11.Fix date format(mm-dd,yyyy)
update orders_cleaned
set order_date=str_to_date(order_date,'%m-%d-%Y')
where order_date regexp '^[0-9]{2}-[1-3][0-9]-[0-9]{4}';

-- Query 12.Fix date format(dd-mm-yyyy)
update orders_cleaned
set order_date=str_to_date(order_date,'%d-%m-%Y')
where order_date regexp '^[0-9]{2}-[0-9]{2}-[0-9]{4}';

-- Query 13. Find null dates

select *
from orders_cleaned
where order_date is null;

-- Query 14.Replace missing date (2024-01-01)
update orders_cleaned
set order_date='2024-01-01'
where order_date is null;

-- Query 15. Fix negative valueamount

update orders_cleaned
set amount=abs(amount)
where amount<0;

-- Query 16. Fix null amount with 0

update orders_cleaned
set amount=0
where amount is null;

describe orders_cleaned;


-- Change datatypes


alter table orders_cleaned
modify order_id int not null primary key;

alter table orders_cleaned
modify customer_name varchar(100);

alter table orders_cleaned
modify email varchar(100);

alter table orders_cleaned
modify city varchar(100);

alter table orders_cleaned
modify order_date date;

alter table orders_cleaned
modify amount int;

        