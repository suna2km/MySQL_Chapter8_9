/********************************************************
Date: 2026-12-1
Name: Suna Aregay
Chapter 8 & 9 Assignment
Github URL: https://github.com/suna2km/MySQL_Chapter8_9
*********************************************************/
/*************************************************************
Query 1: Write a query that generates a new userid and email for all of it’s customers by using a subquery as a inline view (temp table).
Query 1.A: First get the following query working that will generate a new userid for all customers. How to generate userid:
• First CONCAT the following parts: first 2 letters of the first name , an underscore, first 5 letters of the last name, the customer id
• Then LOWER case all letters
Query 1.B: Generate a new company email for all customers, by using the previous query as a subquery in your FROM clause, that returns all the data from the
subquery using the wildcard character, plus generating the new email based on the userid followed by @sakila.org
**************************************************************/
-- Query 1.A
SELECT customer_id, first_name, last_name,
		LOWER(CONCAT(LEFT(first_name, 2), '_',
                 LEFT(last_name, 5), customer_id)) AS userid
FROM customer;
-- Query 1.B 
SELECT *
FROM (SELECT customer_id, first_name, last_name,
		LOWER(CONCAT(LEFT(first_name, 2), '_',
                 LEFT(last_name, 5), customer_id)) AS userid,
                 CONCAT(user_id, '@sakila.org'))
