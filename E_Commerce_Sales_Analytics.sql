create database E_Commerce_Sales_Analytics;
use E_Commerce_Sales_Analytics;




-- E-Commerce Sales Analytics 

-- A. Sales Performance Analysis
-- 1. Calculate Total Revenue, Total Orders, Total Quantity Sold and AOV
SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(
        SUM(revenue) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value
FROM sales;


-- 2. Analyze Monthly and Yearly Revenue Trends
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(revenue), 2) AS monthly_revenue
FROM sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY
    year,
    month;

-- 3. Identify Top 5 Product Categories Based on Revenue
SELECT
    product_category,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY product_category
ORDER BY total_revenue DESC
LIMIT 5;


-- 4. Calculate Category-wise Orders, Revenue, Quantity and AOV
SELECT
    product_category,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(revenue) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value
FROM sales
GROUP BY product_category
ORDER BY total_revenue DESC;


-- 5. Identify Highest and Lowest Revenue-generating Months
SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(revenue), 2) AS total_revenue,
    CASE
        WHEN SUM(revenue) = (
            SELECT MAX(monthly_revenue)
            FROM (
                SELECT SUM(revenue) AS monthly_revenue
                FROM sales
                GROUP BY YEAR(order_date), MONTH(order_date)
            ) AS highest_month
        ) THEN 'Highest Revenue'
        WHEN SUM(revenue) = (
            SELECT MIN(monthly_revenue)
            FROM (
                SELECT SUM(revenue) AS monthly_revenue
                FROM sales
                GROUP BY YEAR(order_date), MONTH(order_date)
            ) AS lowest_month
        ) THEN 'Lowest Revenue'
    END AS revenue_status
FROM sales
GROUP BY YEAR(order_date), MONTH(order_date), MONTHNAME(order_date)
HAVING revenue_status IS NOT NULL
ORDER BY total_revenue DESC;


-- 7. Identify Top-performing Region Based on Revenue and Order Volume
SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC, total_orders DESC
LIMIT 1;


-- 8. Compare Product Category Performance Across Regions
SELECT
    region,
    product_category,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY
    region,
    product_category
ORDER BY
    region,
    total_revenue DESC;


-- 9. Calculate Each Category's Percentage Contribution to Total Revenue
SELECT
    product_category,
    ROUND(SUM(revenue), 2) AS category_revenue,
    ROUND(
        SUM(revenue) * 100 /
        (SELECT SUM(revenue) FROM sales),
        2
    ) AS revenue_contribution_percentage
FROM sales
GROUP BY product_category
ORDER BY revenue_contribution_percentage DESC;


-- 10. Analyze Average Selling Price and Average Discount Across Categories
SELECT
    product_category,
    ROUND(AVG(unit_price), 2) AS average_selling_price,
    ROUND(AVG(discount) * 100, 2) AS average_discount_percentage,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY product_category
ORDER BY average_selling_price DESC;


-- C. Customer & Payment Analysis
-- 11. Identify Top 10 Customers Based on Total Revenue
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;


-- 12. Segment Customers into One-Time and Repeat Customers
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders
    FROM sales
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_segment,
    COUNT(*) AS total_customers
FROM customer_orders
GROUP BY customer_segment;


-- 13. Calculate Customer-wise Orders, Revenue and AOV
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(revenue) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value
FROM sales
GROUP BY customer_id
ORDER BY total_revenue DESC;


-- 14. Analyze Revenue and Order Distribution by Payment Method
SELECT
    payment_method,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_order_value,
    ROUND(
        SUM(revenue) * 100 /
        (SELECT SUM(revenue) FROM sales),
        2
    ) AS revenue_contribution_percentage
FROM sales
GROUP BY payment_method
ORDER BY total_revenue DESC;


-- 15. Analyze Relationship Between Discount, Delivery Days, Customer Ratings and Revenue
-- For this requirement, perform three separate analyses.

-- A. Discount vs Revenue
SELECT
    CASE
        WHEN discount < 0.10 THEN '0-10%'
        WHEN discount < 0.20 THEN '10-20%'
        WHEN discount < 0.30 THEN '20-30%'
        ELSE '30-35%'
    END AS discount_range,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(discount) * 100, 2) AS average_discount_percentage,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_revenue
FROM sales
GROUP BY discount_range
ORDER BY MIN(discount);


-- B. Delivery Days vs Revenue and Customer Ratings
SELECT
    CASE
        WHEN delivery_days <= 2 THEN '1-2 Days'
        WHEN delivery_days <= 5 THEN '3-5 Days'
        WHEN delivery_days <= 8 THEN '6-8 Days'
        ELSE 'Above 8 Days'
    END AS delivery_range,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(delivery_days), 2) AS average_delivery_days,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(customer_rating), 2) AS average_customer_rating
FROM sales
GROUP BY delivery_range
ORDER BY MIN(delivery_days);


-- C. Customer Ratings vs Revenue
SELECT
    CASE
        WHEN customer_rating < 2 THEN 'Low Rating (1-1.9)'
        WHEN customer_rating < 3 THEN 'Below Average (2-2.9)'
        WHEN customer_rating < 4 THEN 'Average (3-3.9)'
        ELSE 'High Rating (4-5)'
    END AS rating_category,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(customer_rating), 2) AS average_rating,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_revenue
FROM sales
GROUP BY rating_category
ORDER BY MIN(customer_rating);