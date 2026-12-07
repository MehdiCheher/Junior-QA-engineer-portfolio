-- 1. Find duplicate email addresses.
SELECT email, COUNT(*) AS duplicate_count
FROM customers
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;

-- 2. Find orders that do not reference an existing customer.
-- This query is useful if referential integrity was not enforced on import.
SELECT o.*
FROM orders AS o
LEFT JOIN customers AS c ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

-- 3. Find invalid quantities or prices.
SELECT *
FROM orders
WHERE quantity <= 0 OR unit_price < 0;

-- 4. Compare stored order totals with calculated totals.
SELECT
    order_id,
    quantity,
    unit_price,
    order_total,
    quantity * unit_price AS calculated_total
FROM orders
WHERE order_total <> quantity * unit_price;

-- 5. Find customers with missing required information.
SELECT *
FROM customers
WHERE full_name IS NULL OR TRIM(full_name) = ''
   OR email IS NULL OR TRIM(email) = '';
