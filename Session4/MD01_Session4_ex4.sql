create table class.Products(
    id serial primary key ,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price NUMERIC(15,0),
    stock INT,
    manufacturer VARCHAR(100)
);

INSERT INTO class.Products (name, category, price, stock, manufacturer)
VALUES
    ('Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
    ('Chuột Logitech M90', 'Phụ kiện', 150000, 50, 'Logitech'),
    ('Bàn phím cơ Razer', 'Phụ kiện', 2200000, 0, 'Razer'),
    ('Macbook Air M2', 'Laptop', 32000000, 7, 'Apple'),
    ('iPhone 14 Pro Max', 'Điện thoại', 35000000, 15, 'Apple'),
    ('Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
    ('Tai nghe AirPods 3', 'Phụ kiện', 4500000, NULL, 'Apple');
--
insert into class.Products (name, category, price, stock, manufacturer)
values ('chuột không dây logitech m170', 'phụ kiện', 300000, 20, 'logitech');
--
update class.Products
set price = price * 1.1
where manufacturer = 'apple';
--
delete from class.Products
where stock = 0;
--
select *
from class.Products
where price between 1000000 and 30000000;

--
select *
from class.Products
where stock is null;
--
select distinct manufacturer
from class.Products;

--
select *
from class.Products
order by price desc, name asc;
--
select *
from class.Products
where name ilike '%laptop%';
--
select *
from class.Products
order by price desc
limit 2;