-- Customers
INSERT INTO customers (name, email, address) VALUES
('Alice', 'alice@example.com', '123 Main St'),
('Bob', 'bob@example.com', '456 Elm St'),
('Charlie', 'charlie@example.com', '789 Oak St');


-- Products
INSERT INTO products (name, price, description) VALUES
('Product A', 30.00, 'Product A is a HP Laptop'),
('Product B', 25.00, 'New Apple 17 watch'),
('Product C', 40.00, 'iphone 17Pro');

-- Orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 10 DAY, 55.00),
(2, CURDATE() - INTERVAL 40 DAY, 25.00),
(3, CURDATE() - INTERVAL 5 DAY, 75.00);