-- Q1
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- Q2
SELECT c.name, SUM(o.total_amount) AS total_orders
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.name;

-- Q3
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- Q4
ALTER TABLE products
ADD COLUMN discount DECIMAL(5,2) DEFAULT 0;

-- Q5
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- Q7
SELECT c.name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- Q8
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- Q9
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT DEFAULT 1,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Q10
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 30.00),
(1, 2, 1, 25.00),
(3, 3, 1, 75.00);

SELECT AVG(total_amount) AS average_order_total
FROM orders;