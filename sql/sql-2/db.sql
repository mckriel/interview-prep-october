CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(300) UNIQUE NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2),
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10, 2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_name, email, registration_date) VALUES
('Alice Johnson', 'alice@email.com', '2024-01-15'),
('Bob Smith', 'bob@email.com', '2024-02-20'),
('Carol Davis', 'carol@email.com', '2024-03-10'),
('David Wilson', 'david@email.com', '2024-04-05'),
('Eva Brown', 'eva@email.com', '2024-05-12'),
('Frank Miller', 'frank@email.com', '2024-06-08'),
('Grace Taylor', 'grace@email.com', '2024-07-15'),
('Henry Clark', 'henry@email.com', '2024-08-20'),
('Iris White', 'iris@email.com', '2024-09-10'),
('Jack Green', 'jack@email.com', '2024-10-01');

INSERT INTO products (name, category, price) VALUES
('Laptop Pro', 'Electronics', 1299.99),
('Wireless Mouse', 'Electronics', 29.99),
('Coffee Maker', 'Appliances', 89.99),
('Book: SQL Mastery', 'Books', 19.99),
('Gaming Chair', 'Furniture', 299.99),
('Smartphone', 'Electronics', 799.99),
('Desk Lamp', 'Furniture', 45.99),
('Protein Powder', 'Health', 39.99),
('Running Shoes', 'Sports', 129.99),
('Tablet', 'Electronics', 399.99),
('Vintage Typewriter', 'Collectibles', 499.99),
('Rare Coin Set', 'Collectibles', 2999.99),
('Antique Vase', 'Collectibles', 899.99);

INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(1, '2025-01-15', 1329.98, 'completed'),
(2, '2025-01-20', 89.99, 'completed'),
(3, '2025-02-10', 319.98, 'completed'),
(1, '2025-02-25', 799.99, 'completed'),
(4, '2025-03-05', 45.99, 'completed'),
(5, '2025-03-15', 1299.99, 'completed'),
(2, '2025-04-08', 169.98, 'completed'),
(6, '2025-04-20', 399.99, 'completed'),
(1, '2025-05-10', 2099.97, 'completed'),
(7, '2025-05-15', 89.99, 'completed'),
(8, '2025-05-20', 329.98, 'completed'),
(1, '2025-06-05', 1499.98, 'completed'),
(9, '2025-06-15', 799.99, 'completed'),
(3, '2025-06-25', 459.97, 'completed'),
(10, '2025-07-10', 89.99, 'completed'),
(2, '2025-07-20', 299.99, 'completed'),
(4, '2025-08-15', 819.98, 'completed'),
(5, '2025-08-25', 199.98, 'completed'),
(6, '2025-09-10', 1329.98, 'completed'),
(7, '2025-09-20', 45.99, 'completed'),
(1, '2025-10-01', 929.98, 'completed'),
(8, '2025-10-05', 399.99, 'completed');

INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 1299.99),
(1, 2, 1, 29.99),
(2, 3, 1, 89.99),
(3, 5, 1, 299.99),
(3, 4, 1, 19.99),
(4, 6, 1, 799.99),
(5, 7, 1, 45.99),
(6, 1, 1, 1299.99),
(7, 8, 2, 39.99),
(7, 9, 1, 129.99),
(8, 10, 1, 399.99),
(9, 1, 1, 1299.99),
(9, 6, 1, 799.99),
(10, 3, 1, 89.99),
(11, 5, 1, 299.99),
(11, 2, 1, 29.99),
(12, 1, 1, 1299.99),
(12, 8, 5, 39.99),
(13, 6, 1, 799.99),
(14, 4, 3, 19.99),
(14, 1, 1, 1299.99),
(14, 9, 1, 129.99),
(15, 6, 1, 799.99),
(15, 4, 1, 19.99),
(16, 8, 5, 39.99),
(17, 1, 1, 1299.99),
(17, 2, 1, 29.99),
(18, 7, 1, 45.99),
(19, 6, 1, 799.99),
(19, 9, 1, 129.99),
(20, 10, 1, 399.99);

-- QUERY 1: Find the top 5 customers by total order value in the last 6 months

-- APPROACH:
-- [x] decide what to display in the SELECT statement
-- [x] combine the order value of all the customers
-- [x] combine the total orders for the customers
-- [x] join the customer and orders table 
-- [x] group by
-- [x] filter by the last 6 months
-- [x] order by total spent
-- [x] only show 5 entries in desecending order

SELECT c.customer_name, COUNT(o.order_id) AS total_orders, SUM(o.total_amount) AS total_order_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY c.customer_id, c.customer_name, c.email
ORDER BY total_order_amount DESC
LIMIT 5;

-- QUERY 2: Calculate the monthly revenue trend for the current year

-- APPROACH:
-- [x] decide what to display in the SELECT statement
-- [x] group orders by month
-- [x] total each months revenue
-- [ ] define what is meant by trend and how it should be displayed
-- [x] limit results to 2025 only

SELECT 
    DATE_FORMAT(order_date, '%b') AS month,
    SUM(total_amount) AS total_revenue,
    CONCAT(
        ROUND(
            (
                (SUM(total_amount) - LAG(SUM(total_amount)) OVER (ORDER BY MONTH(order_date)))
                / LAG(SUM(total_amount)) OVER (ORDER BY MONTH(order_date))
            ) * 100,
            2
        ), ' %'
    ) as 'trend %'
FROM orders
WHERE YEAR(order_date) = 2025
GROUP BY MONTH(order_date), DATE_FORMAT(order_date, '%b')
ORDER BY MONTH(order_date);