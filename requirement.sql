
-- requirement.sql
-- Real-Time SQL Requirements (Q1 to Q10)
-- Use this file as a problem statement reference

/* Q1 Customer Performance Analysis
For each city and customer type, calculate total order amount and total quantity.
Classify customers using CASE WHEN:
- Elite Customer → total amount ≥ 100000
- Valuable Customer → 50000–99999
- Normal Customer → otherwise
Conditions:
- customer name LIKE '%a%'
- product category in ('Electronics','Fashion')
- total quantity > 2
- order by total order amount desc
*/

/* Q2 Product Revenue & Demand Report
For each product category and product name, calculate total revenue and number of orders.
Demand classification:
- High Demand → quantity ≥ 4
- Medium Demand → 2–3
- Low Demand → otherwise
Conditions:
- product name LIKE '%o%'
- order date in Jan–Feb 2024
- total revenue > 60000
- order by total revenue desc
*/

/* Q3 City-Wise Premium Customer Contribution
Display city, customer name, total spending.
Spending classification:
- Platinum → ≥ 90000
- Gold → 60000–89999
- Silver → otherwise
Conditions:
- only Premium customers
- city LIKE '%i%'
- customers with more than 1 order
- order by total spending desc
*/

/* Q4 Category-Wise Sales Health Check
For each product category, calculate total sales, average order value, and total quantity.
Health classification:
- Excellent → avg order value ≥ 40000
- Good → 20000–39999
- Needs Improvement → otherwise
Conditions:
- category LIKE '%e%'
- customers from Delhi, Mumbai, Pune
- total quantity > 3
- order by average order value desc
*/

/* Q5 Customer Order Frequency & Value
For each customer and city, calculate total orders, total amount, and average order amount.
Classification:
- Frequent High-Value → orders ≥ 2 AND total amount ≥ 70000
- Frequent Low-Value → orders ≥ 2 AND total amount < 70000
- Occasional → otherwise
Conditions:
- customer name LIKE '%i%'
- product price > 5000
- order by total amount desc
*/

/* Q6 Monthly & Category Sales Trend
For each month and product category, calculate total sales and total quantity.
Performance classification:
- High Growth → total sales ≥ 80000
- Stable → 40000–79999
- Low → otherwise
Conditions:
- category LIKE '%Elect%'
- orders in year 2024
- total quantity > 2
- order by month and total sales desc
*/

/* Q7 Metro vs Non-Metro Revenue Analysis
Display city type (Metro / Non-Metro) and product category.
Calculate total revenue and total orders.
Conditions:
- customer name LIKE 'A%' OR 'S%'
- order amount > 10000
- total revenue > 50000
- order by total revenue desc
*/

/* Q8 Customer Category Loyalty Report
For each customer type and city, calculate total spending and total quantity.
Loyalty classification:
- Highly Loyal → quantity ≥ 4
- Moderately Loyal → 2–3
- Low Loyalty → otherwise
Conditions:
- city LIKE '%e%'
- category in ('Accessories','Electronics')
- total spending > 30000
- order by total quantity desc
*/

/* Q9 Product Sales Contribution by City
Display city, product category, total sales.
Contribution classification:
- Major Contributor → ≥ 70000
- Minor Contributor → otherwise
Conditions:
- product name LIKE '%a%'
- Regular customers only
- total sales > 20000
- order by total sales desc
*/

/* Q10 Customer & Product Profitability Overview
For each customer name and product category, calculate total order amount and total quantity.
Profitability classification:
- Highly Profitable → total amount ≥ 80000
- Moderately Profitable → 40000–79999
- Low Profit → otherwise
Conditions:
- product price > 10000
- customer name LIKE '%r%'
- total quantity ≥ 2
- order by total amount desc
*/
