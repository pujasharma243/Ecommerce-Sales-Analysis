-- TOTAL REVENUE
SELECT ROUND(SUM(payment_value), 2) AS total_revenue
FROM Payments;

-- MONTHLY REVENUE
SELECT 
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    SUM(p.payment_value) AS monthly_revenue
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;

-- TOP 10 PRODUCTS
SELECT product_id, COUNT(order_item_id) AS total_quantity_sold
FROM Order_Items
GROUP BY product_id
ORDER BY total_quantity_sold DESC
LIMIT 10;

-- TOP CUSTOMERS
SELECT 
    c.customer_id,
    SUM(p.payment_value) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- TOTAL ORDERS & CUSTOMERS
SELECT
COUNT(DISTINCT order_id) AS total_orders,
COUNT(DISTINCT customer_id) AS total_customers
FROM Orders;

-- PAYMENT METHOD
SELECT payment_type, COUNT(*) AS usage_count
FROM Payments
GROUP BY payment_type;

-- AVG ORDER VALUE
SELECT ROUND(AVG(order_total),2) AS avg_order_value
FROM (
    SELECT o.order_id, SUM(p.payment_value) AS order_total
    FROM Orders o
    JOIN Payments p ON o.order_id = p.order_id
    GROUP BY o.order_id
) sub;

-- REPEAT CUSTOMERS
SELECT customer_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING total_orders > 1;

-- REVENUE BY STATE
SELECT c.customer_state, SUM(p.payment_value) AS total_revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id
GROUP BY c.customer_state;

-- DELIVERY TIME
SELECT AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)) AS avg_delivery_days
FROM Orders
WHERE order_status = 'delivered';

-- RFM ANALYSIS
SELECT 
    o.customer_id,
    DATEDIFF(CURDATE(), MAX(o.order_purchase_timestamp)) AS recency,
    COUNT(o.order_id) AS frequency,
    SUM(p.payment_value) AS monetary
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id
GROUP BY o.customer_id;