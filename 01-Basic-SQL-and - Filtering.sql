--creating customer-data
CREATE TABLE customer_data(
customer_id INT PRIMARY KEY,
customer_name VARCHAR  (20),
customer_gender VARCHAR (10),
customer_location VARCHAR (50),
customer_email VARCHAR (100)
);
--using select statment

  SELECT*
  FROM customer_data
  
 SELECT customer_name
  FROM customer_data

  SELECT customer_name ,customer_email ,customer_LOCATION
  FROM customer_data

--displaying the 10 first customers

SELECT*
FROM customer_data
ORDER BY customer_id ASC
LIMIT 10

-- arranging names in alphabetical order

SELECT*
FROM customer_data
ORDER BY customer_name asc

--finding customers from kenya and uganda

SELECT*
FROM customer_data
WHERE customer_location ='Kenya';

SELECT*
FROM customer_data
WHERE customer_location = 'Uganda'

--displaying customers id who are greater than 50

SELECT*
FROM customer_data
WHERE customer_id >50

--finding customers whose name starts with A

SELECT *
FROM customer_data
WHERE customer_name LIKE 'A%'


  