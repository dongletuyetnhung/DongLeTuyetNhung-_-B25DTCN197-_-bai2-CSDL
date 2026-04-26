create database mini_mart;
use mini_mart;

create table customers(
customer_id int primary key auto_increment,
full_name varchar(100) not null,
phone varchar(15) unique,
address varchar(255),
customer_type enum('normal', 'vip') default 'normal'
);

create table products (
product_id int primary key auto_increment,
product_name varchar(100) not null,
category varchar(50),
price decimal(10,2) not null check (price >= 0),
stock int not null check (stock >= 0)
);


create table orders (
order_id int primary key auto_increment,
customer_id int,
order_date date,
status enum ('completed','cancelled') default 'completed',
foreign key (customer_id) references customers (customer_id)
);

create table order_details(
order_detail_id int primary key auto_increment,
order_id int,
product_id int,
quantity int not null check(quantity > 0),
total_price decimal (10,2) not null,
 FOREIGN KEY (order_id) REFERENCES orders(id),
 FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (full_name, phone, address, customer_type)
 VALUES
('Nguyen Van A','090000001','Ha Noi','VIP'),
('Tran Thi B','090000002','Hai Phong','Normal'),
('Le Van C','090000003','Da Nang','VIP'),
('Pham Thi D','090000004','HCM','Normal'),
('Hoang Van E','090000005','Ha Noi','Normal'),
('Do Thi F','090000006','Hue','Normal'),       
('Nguyen Van G','090000007','Can Tho','Normal');


INSERT INTO products (product_name, category, price, stock) 
VALUES
('Sua tuoi','Food',20000,50),
('Banh mi','Food',10000,100),
('Mi goi','Food',5000,200),
('Nuoc ngot','Drink',15000,80),
('Tra sua','Drink',30000,60),
('Cafe','Drink',25000,70),
('Dau goi','Personal Care',80000,40),
('Sua tam','Personal Care',90000,30),
('Kem danh rang','Personal Care',30000,20),
('Nuoc rua chen','Personal Care',25000,0); 


INSERT INTO orders (customer_id, order_date, status) 
VALUES
(1,'2026-04-01','completed'),
(2,'2026-04-02','completed'),
(3,'2026-04-03','cancelled'),
(4,'2026-04-04','completed'),
(7,'2026-04-05','completed');


INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES
(1,1,2,40000),
(1,2,3,30000),
(1,4,1,15000),

(2,3,5,25000),
(2,5,1,30000),

(3,2,2,20000),
(3,6,1,25000),

(4,7,1,80000),
(4,8,1,90000),

(5,1,1,20000),
(5,9,2,60000),
(5,3,3,15000);

select* from products
where category = 'drink' and price between 10000 and 50000
and stock > 0;

select * from customers
where full_name like 'Nguyễn%' or address = 'Hà Nội';

select o.order_id, o.order_date, o.status, c.full_name from orders o
join customers c on c.customer_id = o.customer_id
order by order_date DESC;

SELECT c.full_name, o.order_date, p.product_name, o.quantity, p.price
FROM orders o
JOIN customers c ON o.customer_id = c.customers_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.products_id;

SELECT * FROM customers c
LEFT JOIN orders o ON c.customers_id = o.customer_id
WHERE o.order_id IS NULL;
