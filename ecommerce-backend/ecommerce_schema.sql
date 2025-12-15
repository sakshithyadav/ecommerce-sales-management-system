CREATE DATABASE ecommerce_db;
use ecommerce_db;
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    city VARCHAR(50)
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    stock INT CHECK (stock >= 0),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    status VARCHAR(20) CHECK (status IN ('PLACED','PAID','CANCELLED')),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_mode VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO categories (category_name) VALUES
('Electronics'),('Clothing'),('Books'),('Home'),('Sports');

INSERT INTO users (name,email,phone,city) VALUES
('Amit','amit@gmail.com','900000001','Delhi'),
('Ravi','ravi@gmail.com','900000002','Hyderabad'),
('Neha','neha@gmail.com','900000003','Bangalore'),
('Priya','priya@gmail.com','900000004','Mumbai'),
('Rahul','rahul@gmail.com','900000005','Chennai'),
('Kiran','kiran@gmail.com','900000006','Pune'),
('Sneha','sneha@gmail.com','900000007','Delhi'),
('Vikas','vikas@gmail.com','900000008','Noida'),
('Anu','anu@gmail.com','900000009','Kochi'),
('Arjun','arjun@gmail.com','900000010','Trivandrum');

INSERT INTO products (product_name,price,stock,category_id) VALUES
('Laptop',60000,20,1),
('Mobile',25000,50,1),
('Headphones',2000,100,1),
('T-Shirt',800,200,2),
('Jeans',1500,150,2),
('Novel Book',500,300,3),
('Cooking Pan',1200,80,4),
('Cricket Bat',3000,60,5);

INSERT INTO orders (user_id,order_date,status) VALUES
(1,'2024-01-10','PLACED'),
(2,'2024-01-11','PAID'),
(3,'2024-01-12','PAID'),
(4,'2024-01-13','CANCELLED');

INSERT INTO payments (order_id,payment_date,amount,payment_mode) VALUES
(2,'2024-01-11',25000,'UPI'),
(3,'2024-01-12',2900,'CARD');

START TRANSACTION;

INSERT INTO orders (user_id,order_date,status)
VALUES (5,CURDATE(),'PLACED');

INSERT INTO order_items (order_id,product_id,quantity)
VALUES (LAST_INSERT_ID(),1,1);

UPDATE products
SET stock = stock - 1
WHERE product_id = 1;

COMMIT;

 SELECT SUM(amount) AS total_revenue FROM payments;
 SELECT u.name, SUM(p.amount) AS spent
FROM users u
JOIN orders o ON u.user_id=o.user_id
JOIN payments p ON o.order_id=p.order_id
GROUP BY u.user_id
ORDER BY spent DESC;
 SELECT pr.product_name, SUM(oi.quantity) AS sold
FROM products pr
JOIN order_items oi ON pr.product_id=oi.product_id
GROUP BY pr.product_id
ORDER BY sold DESC;
