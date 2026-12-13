create database db;
use db;
create table students(student_id int,student_name char,student_class char);
select * from students;
insert into students values (001,'akhil',9),(002,'sona',10),(003,'anju',7),(005,'ajith',6);
alter table students modify student_class int;
alter table students change student_name student_name varchar(100);
alter table students modify student_id int primary key;
describe students;
alter table students drop primary key;
alter table students change student_id STUDENT_ID int;
alter table students change student_name STUDENT_NAME varchar(100);
alter table students change student_class STUDENT_CLASS varchar(100);


update students set STUDENT_ID = STUDENT_ID+999 order by STUDENT_ID desc;
SET SQL_SAFE_UPDATES = 0;
SET SQL_SAFE_UPDATES = 1;

alter table students add column Hello int;
alter table students add column Hellos  int first;

alter table students drop column Hello;
alter table students drop column Hellos;

select * from students;


################ Primary key ######################
create table customers(customer_id int primary key,name varchar(100) not null,email varchar(60),
 CHECK (email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$'));
 alter table customers modify customer_id int auto_increment;
 alter table customers auto_increment=1000;
 select * from customers;
 insert into customers values(1000,'neethu','neethu.abin@gmail.com');
 truncate table customers;
insert into customers (name, email)
values('Akhil', 'akhil@gmail.com'),('Sona', 'sona@yahoo.com'),('Anju', 'anju123@gmail.com'),('Ajith', 'ajith@outlook.com'),('Rahul', 'rahul@gmail.com'),('Sneha', 'sneha@company.in'),('Arun', 'arun2025@hotmail.com'),('Meera', 'meera@proton.me'),
('Vishnu', 'vishnu@gmail.com');

####################foreign key###########################
create table orders(order_id int primary key,customer_id int,order_date date,
foreign key(customer_id) references customers(customer_id));
alter table orders modify order_id int auto_increment;
alter table orders auto_increment=38627;
insert into orders (customer_id, order_date) VALUES (1000, '2026-01-10'), (1001, '2026-01-12'), (1002, '2026-01-15'), (1000, '2026-01-18'), (1003, '2026-01-20'), (1004, '2026-01-22'), (1005, '2026-01-25'), (1001, '2026-02-01'), (1002, '2026-02-05'), (1003, '2026-02-10');
select * from orders;

#####################uniq key############################
select email from customers;
alter table customers modify email varchar(100) unique;

##################### DDL ###########
/*data definition language commands used to define and alter the struture of data base;
create
alter
drop
truncate
*/
#################### DML ########################
/*data manipulation language commands used for managing,maintaining,quering the data base
seletct
update
delete
insert
*/
################### DCL #######################
/*data control language commands used to control access to the data and data structure
grant
revoke
*/
################### TCL #######################
/*transition control data commands used managing transition across data base
commit
roleback
savepoint
*/

#select 
select * from customers;
select * from orders;
select customer_id from orders;
select name  as customers_name from customers;
#where
select * from customers where customer_id > 1003;
#insert into
insert into customers(name,email) values('albin','albin@gmail.com');
insert into orders(customer_id,order_date) values (1010,'2026-01-31');
#update
update customers set email="neethu.m.r@gmail.com" where customer_id=1000;
#delete 
start transaction;
savepoint sp1;
delete from orders where customer_id = 1010;
rollback to sp1;
commit;

#drop and truncate

######################### indexing #############################
create unique index uniq_email on customers(email);
show index from customers;
drop index uniq_email on customers;
select * from customers;
select * from orders;
drop index customer_id on customers;

create unique index customer_id on customers(customer_id);

################# view #############
create view order_id_1000  as select * from orders where customer_id = 1000;
drop view customer_100;
drop view  order_id_1000;
select * from customer_100;
select * from order_id_1000;

select order_id from orders as order_derails;

#################### order by #############
select * from customers order by name desc;
select * from customers order by name asc;
select * from orders;
select * from customers;
select order_id from orders order by order_date asc;
select order_id from orders order by order_date desc;

################### group by ############
select customer_id, count(*) from orders group by customer_id;
select customer_id, count(*) as customer_id_count from orders group by customer_id;


################## having ################
select customer_id, count(*) as customer_id_count from orders group by customer_id 
having customer_id > 1003;
select customer_id, count(*) as customer_id_count from orders group by customer_id 
having customer_id_count = 1;

#######################aggricate function##############
select * from orders;
select * from customers;

create table order_items(order_item_id int primary key,order_id int,
product_id int,quantity int,
foreign key (order_id) references orders(order_id));

update order_items set product_id = 199+product_id order by product_id desc;

insert into order_items (order_item_id, order_id, product_id, quantity) values(1, 38627, 1001, 2),(2, 38628, 1003, 1),(3, 38629, 1002, 5),(4, 38630, 1005, 3),(5, 38631, 1004, 2),(6, 38632, 1006, 4),(7, 38633, 1001, 1),(8, 38634, 1007, 6),(9, 38635, 1003, 2),
(10, 38636, 1008, 3);

select * from order_items;

select sum(quantity) from order_items;
select max(quantity) from order_items;
select min(quantity) from order_items;
select avg(quantity) from order_items;
select count(quantity) from order_items;
select product_id, count(*) from order_items group by product_id;

################# join ####################
#inner joins
select * from order_items;
select * from orders;
select * from customers;
select * from orders inner join customers on orders.customer_id = customers.customer_id;
insert into customers(name,email) values('sumo','sumo@gmail.com');
insert into orders(customer_id,order_date) values (1010,'2026-01-31');
select * from customers inner join orders on customers.customer_id = orders.customer_id;
#left join 
select * from customers left join orders on  orders.customer_id = customers.customer_id;
select * from orders left join customers on orders.customer_id = customers.customer_id;
#right join 
select * from customers right join orders on orders.customer_id = customers.customer_id;
select * from orders right join customers on orders.customer_id = customers.customer_id;
#full outer join
select * from customers left join orders on  orders.customer_id = customers.customer_id 
union select * from customers right join orders on orders.customer_id = customers.customer_id;
#cross join
select * from customers cross join orders on orders.customer_id = customers.customer_id;
select * from orders cross join customers on orders.customer_id = customers.customer_id;
#self join
select * from orders self join orders ;
select * from orders;
select * from customers;
select * from order_items;
########################### union ###########
select customer_id from customers union select customer_id from orders;

########################## union all ##############
select customer_id from customers union all select customer_id from orders;

############################ like ##########################
select * from customers where name like 'A%';
select * from customers where name like 'a___';

############################# in ######################
select * from customers where name in ('Anju','Arun');
 
 
 ########################## between #############
 select * from customers;
 select * from customers where customer_id between 1000 and 1004;
 
 select name as customers_name from customers;
 
 ############ subquries #############
select * from orders;
select * from customers;
select * from order_items;
select * from orders where customer_id in (select customer_id from customers where customer_id%2=0);

