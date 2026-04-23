CREATE DATABASE sales_db;
USE sales_db;

CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender VARCHAR(10),
    birth_date DATE
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price INT NOT NULL,
    category_id INT,

    -- Khóa ngoại
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,

    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id INT,
    product_id INT,
    quantity INT,
    price INT,

    PRIMARY KEY (order_id, product_id),

    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Category (category_name) VALUES
('Điện thoại'),
('Laptop'),
('Phụ kiện');

INSERT INTO Customer (full_name, email, gender, birth_date) VALUES
('Nguyễn Văn A', 'a@gmail.com', 'Nam', '2000-01-01'),
('Trần Thị B', 'b@gmail.com', 'Nữ', '1999-05-10'),
('Lê Văn C', 'c@gmail.com', 'Nam', '2001-03-15');

INSERT INTO Product (product_name, price, category_id) VALUES
('iPhone 13', 20000, 1),
('Samsung S22', 18000, 1),
('Macbook M1', 30000, 2),
('Tai nghe', 500, 3);

INSERT INTO Orders (customer_id, order_date) VALUES
(1, '2024-01-01'),
(2, '2024-01-02'),
(1, '2024-01-03');

INSERT INTO Order_Detail VALUES
(1, 1, 1, 20000),
(1, 4, 2, 500),
(2, 2, 1, 18000),
(3, 3, 1, 30000);

SELECT * FROM Customer;

SELECT * FROM Product
WHERE price > 10000;

SELECT o.order_id, c.full_name, o.order_date
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id;

SELECT o.order_id, p.product_name, od.quantity
FROM Order_Detail od
JOIN Product p ON od.product_id = p.product_id
JOIN Orders o ON od.order_id = o.order_id;

SELECT order_id, SUM(quantity * price) AS total
FROM Order_Detail
GROUP BY order_id
HAVING total > 20000;