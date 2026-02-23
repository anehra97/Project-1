
-- Solution.sql
-- Real-Time SQL Queries Q1 to Q10

-- Q1 Customer Performance Analysis
SELECT
    c.city,
    c.customer_type,
    SUM(o.order_amount) AS total_amount,
    SUM(o.quantity) AS total_quantity,
    CASE
        WHEN SUM(o.order_amount) >= 100000 THEN 'Elite Customer'
        WHEN SUM(o.order_amount) BETWEEN 50000 AND 99999 THEN 'Valuable Customer'
        ELSE 'Normal Customer'
    END AS customer_category
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE c.customer_name LIKE '%a%'
  AND p.category IN ('Electronics','Fashion')
GROUP BY c.city, c.customer_type
HAVING SUM(o.quantity) > 2
ORDER BY total_amount DESC;

-- Q2 Product Revenue & Demand Report
SELECT
    p.category,
    p.product_name,
    SUM(o.order_amount) AS total_revenue,
    COUNT(o.order_id) AS order_count,
    CASE
        WHEN SUM(o.quantity) >= 4 THEN 'High Demand'
        WHEN SUM(o.quantity) BETWEEN 2 AND 3 THEN 'Medium Demand'
        ELSE 'Low Demand'
    END AS demand_status
FROM Products p
JOIN Orders o ON p.product_id = o.product_id
WHERE p.product_name LIKE '%o%'
  AND o.order_date BETWEEN '2024-01-01' AND '2024-02-29'
GROUP BY p.category, p.product_name
HAVING SUM(o.order_amount) > 60000
ORDER BY total_revenue DESC;

-- Q3 City-Wise Premium Customer Contribution
SELECT
    c.city,
    c.customer_name,
    SUM(o.order_amount) AS total_spending,
    CASE
        WHEN SUM(o.order_amount) >= 90000 THEN 'Platinum'
        WHEN SUM(o.order_amount) BETWEEN 60000 AND 89999 THEN 'Gold'
        ELSE 'Silver'
    END AS spending_category
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE c.customer_type = 'Premium'
  AND c.city LIKE '%i%'
GROUP BY c.city, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_spending DESC;

-- Q4 Category-Wise Sales Health Check
SELECT
    p.category,
    SUM(o.order_amount) AS total_sales,
    AVG(o.order_amount) AS avg_order_value,
    SUM(o.quantity) AS total_quantity,
    CASE
        WHEN AVG(o.order_amount) >= 40000 THEN 'Excellent'
        WHEN AVG(o.order_amount) BETWEEN 20000 AND 39999 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS category_health
FROM Products p
JOIN Orders o ON p.product_id = o.product_id
JOIN Customers c ON o.customer_id = c.customer_id
WHERE p.category LIKE '%e%'
  AND c.city IN ('Delhi','Mumbai','Pune')
GROUP BY p.category
HAVING SUM(o.quantity) > 3
ORDER BY avg_order_value DESC;

-- Q5 Customer Order Frequency & Value
SELECT
    c.customer_name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    SUM(o.order_amount) AS total_amount,
    AVG(o.order_amount) AS avg_order_amount,
    CASE
        WHEN COUNT(o.order_id) >= 2 AND SUM(o.order_amount) >= 70000 THEN 'Frequent High-Value'
        WHEN COUNT(o.order_id) >= 2 AND SUM(o.order_amount) < 70000 THEN 'Frequent Low-Value'
        ELSE 'Occasional'
    END AS customer_type_category
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE c.customer_name LIKE '%i%'
  AND p.price > 5000
GROUP BY c.customer_name, c.city
ORDER BY total_amount DESC;

-- Q6 Monthly & Category Sales Trend
SELECT
    MONTH(o.order_date) AS order_month,
    p.category,
    SUM(o.order_amount) AS total_sales,
    SUM(o.quantity) AS total_quantity,
    CASE
        WHEN SUM(o.order_amount) >= 80000 THEN 'High Growth'
        WHEN SUM(o.order_amount) BETWEEN 40000 AND 79999 THEN 'Stable'
        ELSE 'Low'
    END AS sales_trend
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
WHERE YEAR(o.order_date) = 2024
  AND p.category LIKE '%Elect%'
GROUP BY MONTH(o.order_date), p.category
HAVING SUM(o.quantity) > 2
ORDER BY order_month, total_sales DESC;

-- Q7 Metro vs Non-Metro Revenue Analysis
SELECT
    CASE
        WHEN c.city IN ('Delhi','Mumbai','Bangalore','Chennai') THEN 'Metro'
        ELSE 'Non-Metro'
    END AS city_type,
    p.category,
    SUM(o.order_amount) AS total_revenue,
    COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE (c.customer_name LIKE 'A%' OR c.customer_name LIKE 'S%')
  AND o.order_amount > 10000
GROUP BY city_type, p.category
HAVING SUM(o.order_amount) > 50000
ORDER BY total_revenue DESC;

-- Q8 Customer Category Loyalty Report
SELECT
    c.customer_type,
    c.city,
    SUM(o.order_amount) AS total_spending,
    SUM(o.quantity) AS total_quantity,
    CASE
        WHEN SUM(o.quantity) >= 4 THEN 'Highly Loyal'
        WHEN SUM(o.quantity) BETWEEN 2 AND 3 THEN 'Moderately Loyal'
        ELSE 'Low Loyalty'
    END AS loyalty_status
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE c.city LIKE '%e%'
  AND p.category IN ('Accessories','Electronics')
GROUP BY c.customer_type, c.city
HAVING SUM(o.order_amount) > 30000
ORDER BY total_quantity DESC;

-- Q9 Product Sales Contribution by City
SELECT
    c.city,
    p.category,
    SUM(o.order_amount) AS total_sales,
    CASE
        WHEN SUM(o.order_amount) >= 70000 THEN 'Major Contributor'
        ELSE 'Minor Contributor'
    END AS contribution_status
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE p.product_name LIKE '%a%'
  AND c.customer_type = 'Regular'
GROUP BY c.city, p.category
HAVING SUM(o.order_amount) > 20000
ORDER BY total_sales DESC;

-- Q10 Customer & Product Profitability Overview
SELECT
    c.customer_name,
    p.category,
    SUM(o.order_amount) AS total_amount,
    SUM(o.quantity) AS total_quantity,
    CASE
        WHEN SUM(o.order_amount) >= 80000 THEN 'Highly Profitable'
        WHEN SUM(o.order_amount) BETWEEN 40000 AND 79999 THEN 'Moderately Profitable'
        ELSE 'Low Profit'
    END AS profitability_status
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE c.customer_name LIKE '%r%'
  AND p.price > 10000
GROUP BY c.customer_name, p.category
HAVING SUM(o.quantity) >= 2
ORDER BY total_amount DESC;
