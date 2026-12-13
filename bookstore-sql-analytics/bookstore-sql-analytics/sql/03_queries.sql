-- 1. Revenue by genre (excluding cancelled orders)
SELECT b.genre,
       ROUND(SUM(b.price * oi.quantity), 2) AS revenue
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN books  b ON b.book_id  = oi.book_id
WHERE o.status <> 'cancelled'
GROUP BY b.genre
ORDER BY revenue DESC;

-- 2. Monthly revenue with running total
WITH monthly AS (
    SELECT strftime('%Y-%m', o.order_date) AS month,
           SUM(b.price * oi.quantity)      AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    JOIN books b        ON b.book_id   = oi.book_id
    WHERE o.status <> 'cancelled'
    GROUP BY month
)
SELECT month,
       revenue,
       SUM(revenue) OVER (ORDER BY month) AS running_total
FROM monthly;

-- 3. Top customers by lifetime spend, ranked
SELECT RANK() OVER (ORDER BY SUM(b.price * oi.quantity) DESC) AS rnk,
       c.name,
       c.city,
       SUM(b.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id   = o.order_id
JOIN books b        ON b.book_id     = oi.book_id
WHERE o.status <> 'cancelled'
GROUP BY c.customer_id;

-- 4. Best-selling book per genre
WITH sales AS (
    SELECT b.genre, b.title, SUM(oi.quantity) AS units,
           ROW_NUMBER() OVER (PARTITION BY b.genre ORDER BY SUM(oi.quantity) DESC) AS rn
    FROM order_items oi
    JOIN orders o ON o.order_id = oi.order_id
    JOIN books  b ON b.book_id  = oi.book_id
    WHERE o.status <> 'cancelled'
    GROUP BY b.genre, b.title
)
SELECT genre, title, units FROM sales WHERE rn = 1;

-- 5. Repeat customers (2+ completed orders)
SELECT c.name, COUNT(*) AS orders_placed
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id
HAVING COUNT(*) >= 2;

-- 6. Books never sold
SELECT b.title
FROM books b
LEFT JOIN order_items oi ON oi.book_id = b.book_id
WHERE oi.book_id IS NULL;

-- 7. Cancellation rate
SELECT ROUND(100.0 * SUM(status = 'cancelled') / COUNT(*), 1) AS cancel_pct
FROM orders;
