CREATE DATABASE IF NOT EXISTS Sales;
USE Sales;

CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    price INT,
    stock INT,
    category_id INT
);

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE,
    status VARCHAR(50),
    customer_id INT
);

CREATE TABLE OrderDetails (
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price INT
);

INSERT INTO Categories (category_name) VALUES
('Nước giải khát'),
('Đồ ăn');

INSERT INTO Products (product_name, price, stock, category_id) VALUES
('Coca Cola',10000,50,1),
('Pepsi',12000,30,1),
('Trà sữa',50000,10,1),
('Bánh mì',15000,20,2),
('Snack',8000,100,2);

INSERT INTO Customers (customer_name, address) VALUES
('Nguyễn Văn A','Hà Nội'),
('Trần Thị B','HCM'),
('Lê Văn C','Hà Nội');

INSERT INTO Orders (order_date, status, customer_id) VALUES
('2024-01-01','completed',1),
('2024-01-05','completed',1),
('2024-02-01','pending',2);

INSERT INTO OrderDetails (order_id, product_id, quantity, unit_price) VALUES
(1,1,10,10000),
(1,2,5,12000),
(2,3,5,50000),
(3,1,1,10000);

SELECT SUM(od.quantity * od.unit_price) AS total_revenue
FROM Orders o
JOIN OrderDetails od ON o.order_id = od.order_id
WHERE o.status = 'completed';

SELECT c.category_name,
       COUNT(p.product_id) AS total_products,
       AVG(p.price) AS avg_price
FROM Categories c
JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_name;

SELECT cu.customer_name,
       SUM(od.quantity * od.unit_price) AS total_spent
FROM Customers cu
JOIN Orders o ON cu.customer_id = o.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
WHERE o.status = 'completed'
GROUP BY cu.customer_name
HAVING SUM(od.quantity * od.unit_price) > 500000;

SELECT AVG(price) FROM Products;

SELECT product_id, product_name, price
FROM Products
WHERE price > 19000;