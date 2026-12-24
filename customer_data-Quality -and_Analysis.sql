-- CUSTOMER DATA QUALITY AND ANALYSIS
-- Project: Customer Data Analysis
-- Database: NAIVAS SUPERMARKET DATABASE

-- 1. Count total customers
SELECT COUNT(*) AS total_customers
FROM customer_data;

-- 2. Find smallest and largest customer IDs
SELECT MIN(customer_id), MAX(customer_id)
FROM customer_data;

-- 3. Check missing ID numbers
SELECT generate_series(1, 97) AS missing_id
EXCEPT
SELECT customer_id FROM customer_data
ORDER BY missing_id;

-- 4. Check duplicate customer IDs
SELECT customer_id, COUNT(*) AS occurrences
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 5. Check duplicate emails
SELECT customer_email, COUNT(*) AS occurrences
FROM customer_data
GROUP BY customer_email
HAVING COUNT(*) > 1;

-- 6. Check missing emails
SELECT *
FROM customer_data
WHERE customer_email IS NULL;

-- 7. Check blank emails
SELECT *
FROM customer_data
WHERE TRIM(customer_email) = '';

-- 8. Check missing or blank names
SELECT *
FROM customer_data
WHERE customer_name IS NULL
   OR TRIM(customer_name) = '';

-- 9. Check missing or blank countries
SELECT *
FROM customer_data
WHERE customer_location IS NULL
   OR TRIM(customer_location) = '';

-- 10. List unique countries
SELECT DISTINCT customer_location
FROM customer_data
ORDER BY customer_location;

-- 11. Count customers by country
SELECT customer_location, COUNT(*) AS total_customers
FROM customer_data
GROUP BY customer_location
ORDER BY total_customers DESC;

-- 12. Countries with more than 5 customers
SELECT customer_location, COUNT(*) AS total_customers
FROM customer_data
GROUP BY customer_location
HAVING COUNT(*) > 5
ORDER BY total_customers DESC;

-- 13. Countries with at least 5 customers
SELECT customer_location, COUNT(*) AS total_customers
FROM customer_data
GROUP BY customer_location
HAVING COUNT(*) >= 5
ORDER BY total_customers DESC;