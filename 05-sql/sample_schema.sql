-- Illustrative schema for SQL QA practice.
-- Syntax is compatible with common relational databases with minor adjustments.

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(150)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    quantity INTEGER,
    unit_price DECIMAL(10, 2),
    order_total DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (customer_id, full_name, email) VALUES
(1, 'Amina Ben Ali', 'amina@example.test'),
(2, 'Youssef Trabelsi', 'youssef@example.test'),
(3, 'Sara Mansour', 'amina@example.test'),
(4, NULL, 'no-name@example.test');

INSERT INTO orders (order_id, customer_id, quantity, unit_price, order_total) VALUES
(101, 1, 2, 10.00, 20.00),
(102, 2, 1, 15.00, 15.00),
(103, 2, 0, 12.00, 0.00),
(104, 4, 3, 5.00, 20.00);
