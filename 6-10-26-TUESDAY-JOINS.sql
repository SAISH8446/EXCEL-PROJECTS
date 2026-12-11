/* BUSINESS PROBLEM
Meesho management has this problem. They have these tables. 
They need this report. Which records should we keep? Let's write the SQL and see the result.
*/

show databases;
create database Meesho;
use Meesho;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO customers
(customer_id, customer_name, city, email)
VALUES
(101, 'Rajeish', 'Pune', 'rajeish@gmail.com'),
(102, 'Sakshi', 'Mumbai', 'sakshi@gmail.com'),
(103, 'Pavan', 'Delhi', 'pavan@gmail.com'),
(104, 'Gauri', 'Pune', 'gauri@gmail.com'),
(105, 'Neha', 'Bangalore', 'neha@gmail.com'),
(106, 'Harsh', 'Hyderabad', 'akash@gmail.com'),
(107, 'Harshada', 'Mumbai', 'meera@gmail.com');

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products
(product_id, product_name, category, price)
VALUES
(201, 'Laptop', 'Electronics', 65000),
(202, 'Smartphone', 'Electronics', 35000),
(203, 'Headphones', 'Electronics', 5000),
(204, 'Office Chair', 'Furniture', 12000),
(205, 'Backpack', 'Accessories', 2500),
(206, 'Smart Watch', 'Electronics', 8000);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
        
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

INSERT INTO orders
(order_id, customer_id, product_id, quantity, order_date)
VALUES
(1001, 101, 201, 1, '2026-10-01'),
(1002, 102, 202, 2, '2026-10-01'),
(1003, 101, 203, 1, '2026-10-02'),
(1004, 103, 204, 1, '2026-10-03'),
(1005, 104, 202, 1, '2026-10-03'),
(1006, 105, 205, 3, '2026-10-04'),
(1007, 102, 201, 1, '2026-10-05'),
(1008, 104, 203, 2, '2026-10-05');

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    manager_id INT
);

INSERT INTO employees
(employee_id, employee_name, department, manager_id)
VALUES
(1, 'Amit', 'Management', NULL),
(2, 'Priya', 'Sales', 1),
(3, 'Rahul', 'Sales', 1),
(4, 'Sneha', 'Marketing', 1),
(5, 'Vikram', 'Sales', 2),
(6, 'Anjali', 'Marketing', 4);

SHOW TABLES;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM employees;

select c.customer_name ,c.city,c.email, o.order_id, o.quantity
FROM customers AS C LEFT JOIN ORDERS AS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID;

-- IN OUTPUT TWO NAMES ARE DIFFERENT OR ARE SAME BUT THERE ORDERID'S ARE DIFFERENT 



