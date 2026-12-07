CREATE DATABASE ecommerce;

use ecommerce;

-- 1)   
-- CREATE TABLE customers(
--  customer_id int Primary key auto_increment,
--  name varchar(50),
--  email varchar(50),
--  address varchar(100)
-- );

-- DROP TABLE customers;

-- INSERT INTO customers (name,email,address)
-- VALUES 
-- ('yash','yash@gmail.com',"Satellite Ahmedabad"),
-- ('karan','karan@gmail.com',"Maninagar Ahmedabad"),
-- ('alice','alice34@gmail.com',"Nikol Ahmedabad"),
-- ('ved','ved@gmail.com',"Vatral Ahmedabad"),
-- ('alice','alice12@gmail.com',"Satellite Ahmedabad");

-- SELECT * from customers;

-- UPDATE customers
-- SET address = "new Satellite"
-- WHERE customer_id = 1;

-- DELETE from customers WHERE customer_id = 4;

-- SELECT * from customers WHERE name = "Alice"

--------------------------------------------------------------------------------

-- 2)
CREATE TABLE orders(
 order_id int Primary key auto_increment,
 customer_id int,
 order_date date,
 total_amount int,
 FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (customer_id,order_date,total_amount)
VALUES 
(1,'2023-12-01',20000),
(1,'2023-12-02',1000),
(3,'2023-12-03',40000),
(5,'2023-12-02',30000),
(3,'2023-12-05',60000);
	
select * from orders;

select * from orders WHERE customer_id = 1;	

UPDATE orders
SET total_amount = 70000
WHERE order_id = 11;

DELETE from orders WHERE order_id = 11;

SELECT * FROM orders
WHERE order_date >= CURDATE() - INTERVAL 30 DAY;

SELECT
MAX(total_amount) AS Highest_Amount,
MIN(total_amount) AS Lowest_Amount,
AVG(total_amount) AS Average_Amount
FROM orders;

------------------------------------------------------------------

-- 3) 
CREATE TABLE products(
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    price INT,
    stock INT
);

INSERT INTO products (product_name, price, stock)
VALUES
('Laptop', 50000, 10),
('Mobile', 20000, 25),
('Keyboard', 1500, 50),
('Mouse', 800, 40),
('Monitor', 12000, 15);

SELECT * from products ORDER BY price desc;

UPDATE products
SET price = 10000
WHERE product_id = 1;

SET SQL_SAFE_UPDATES = 0;

DELETE from products WHERE stock = 0;

SELECT * FROM products
WHERE price BETWEEN 500 AND 2000;

SELECT * FROM products
WHERE price = (SELECT MAX(price) FROM products);

SELECT * FROM products
WHERE price = (SELECT MIN(price) FROM products);

------------------------------------------------------------------

-- 4) 
CREATE TABLE order_details(
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal INT,
    FOREIGN key (product_id) REFERENCES products(product_id)
);

INSERT into order_details(order_id,product_id,quantity,subtotal)
VALUES 
(1,1,21,1000),
(2,1,24,4000),
(3,2,44,7000),
(4,3,66,8000),
(5,2,55,9000),
(6,2,99,30000);

select * from order_details;

select * from products;

SELECT sum(subtotal) from order_details;

SELECT p.product_id,p.product_name,count(p.product_id) AS total_count
from products as p
LEFT JOIN order_details as o
ON p.product_id = o.product_id
group by p.product_name,p.product_id
ORDER BY total_count DESC LIMIT 3;

SELECT product_id,count(*) AS my_count from order_details group by (product_id)	order by my_count DESC;	


---------------------------------- Completed -------------------------------------------