create database storedb1;
use storedb1;
create table employees (
    emp_id int primary key,
    employee_name varchar(50),
    salary decimal(10,2)
);
insert into employees values
(1, 'priya', 45000),
(2, 'jeevi', 52000),
(3, 'aishu', 30000),
(4, 'abi', 60000);
create table products (
    product_id int primary key,
    product_name varchar(50),
    price decimal(10,2)
);
insert into products values
(1, 'laptop', 55000),
(2, 'mouse', 700),
(3, 'keyboard', 1200),
(4, 'monitor', 9000);
create table customers (
    customer_id int primary key,
    customer_name varchar(50)
);
insert into customers values
(1, 'bharathi'),
(2, 'rahul'),
(3, 'sneha');
create table orders (
    order_id int primary key,
    customer_id int,
    product_id int,
    order_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id),
    foreign key (product_id) references products(product_id)
);
insert into orders values
(101, 1, 1, 55000),
(102, 2, 3, 1200),
(103, 1, 2, 700);
select employee_name, salary
from employees
where salary > (select avg(salary) from employees);
select product_name, price
from products
where price > (select min(order_amount) from orders);
select customer_name
from customers
where customer_id in (select customer_id from orders);
select 
    customer_name,
    (select count(*) from orders where orders.customer_id = customers.customer_id) as total_orders
from customers;
select 
    case 
        when exists (select * from products where product_name = 'laptop')
        then 'product available'
        else 'not available'
    end as product_status;
