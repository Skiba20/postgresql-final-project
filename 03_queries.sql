
-- =========================================
-- 03_queries.sql
-- Online Store Database
-- 10 Analytical SQL Queries
-- =========================================


-- QUERY 1
-- Find 5 most expensive products
-- within the price range 5,000 - 60,000

SELECT
    product_name,
    price
FROM products
WHERE price BETWEEN 5000 AND 60000
ORDER BY price DESC
LIMIT 5;


-- QUERY 2
-- Find unique product names containing
-- "phone" or "SQL" in selected categories

SELECT DISTINCT
    p.product_name,
    c.category_name
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id
WHERE
    (p.product_name ILIKE '%phone%'
     OR p.product_name ILIKE '%SQL%')
    AND c.category_name IN ('Electronics', 'Books')
ORDER BY p.product_name;


-- QUERY 3
-- Find products without descriptions
-- and show their description status

SELECT
    product_name,
    description,
    CASE
        WHEN description IS NULL THEN 'Description missing'
        ELSE 'Description available'
    END AS description_status
FROM products
WHERE description IS NULL
   OR description IS NOT NULL
ORDER BY product_name;


-- QUERY 4
-- Display orders with customer names
-- and purchased product names

SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_total
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
ORDER BY o.order_id;


-- QUERY 5
-- Find customers who have never placed an order

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- QUERY 6
-- Calculate number of orders,
-- total order value and average order value
-- for each customer

WITH order_totals AS (
    SELECT
        o.order_id,
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(ot.order_id) AS total_orders,
    COALESCE(SUM(ot.order_total), 0) AS total_spent,
    COALESCE(ROUND(AVG(ot.order_total), 2), 0) AS average_order_value
FROM customers c
LEFT JOIN order_totals ot
    ON c.customer_id = ot.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spent DESC;


-- QUERY 7
-- Find customers who have placed
-- two or more orders

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING COUNT(o.order_id) >= 2
ORDER BY total_orders DESC;


-- QUERY 8
-- Find products with prices
-- higher than the average product price

SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
)
ORDER BY price DESC;


-- QUERY 9
-- Calculate revenue by product category
-- and display the three leading categories

WITH category_revenue AS (
    SELECT
        c.category_id,
        c.category_name,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM categories c
    INNER JOIN products p
        ON c.category_id = p.category_id
    INNER JOIN order_items oi
        ON p.product_id = oi.product_id
    INNER JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.status <> 'cancelled'
    GROUP BY c.category_id, c.category_name
)
SELECT
    category_name,
    total_revenue
FROM category_revenue
ORDER BY total_revenue DESC
LIMIT 3;


-- QUERY 10
-- Rank products by price
-- within each product category

SELECT
    c.category_name,
    p.product_name,
    p.price,
    ROW_NUMBER() OVER (
        PARTITION BY p.category_id
        ORDER BY p.price DESC
    ) AS price_rank
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id
ORDER BY
    c.category_name,
    price_rank;
