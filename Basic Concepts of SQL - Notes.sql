use MyDatabase;

--*******************ORDER BY*********************
--NESTED SORTING
SELECT *
FROM customers
ORDER BY country ASC,
		 score DESC





--**************** GROUP BY****************
--Combines rows with same values. Aggregates a column by another column

-- Calculating the Total Score by Country
SELECT 
	country,
	SUM(score) as total_score,
	first_name -- if we add this new column then we also need to add it to GROUP BY clause
FROM customers
GROUP BY 
	country,
	first_name
ORDER BY total_score DESC

-- Calculate the total score and total number of customers for each country
SELECT 
	country,
	SUM(score) as total_score,
	COUNT(DISTINCT id) as total_customers
FROM customers
GROUP BY country







--*********************** HAVING **********************
SELECT 
	country,
	SUM(score) as total_score,
	COUNT(id) as total_customers
FROM customers
GROUP BY country
HAVING SUM(score) > 800



-- ** NOTE : If you want to filter the data BEFORE the aggregation (group by) then use filter in WHERE clause
-- ** NOTE : If you want to filter the data AFTER the aggregation (group by) then use filter in HAVING clause

-- ** So the flow goes like this FROM -> WHERE -> GROUP BY -> HAVING



-- Question Set:
/* Find the average score for each country considering only customers with a score not equal to 0 and 
return only those countries with an average score greater than 430 */

SELECT 
	country,
	AVG(score) as avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430



-- Note : Avoid using DISTINCT when not necessary since it is an EXPENSIVE Operation



-- ****** TOP *************************************
SELECT TOP 3 *
FROM customers

-- Retreive the top 3 customers with the highest scores
SELECT TOP 3 *
FROM customers
ORDER BY score DESC

-- Get the data on the most recent two orders
SELECT TOP 2 *
FROM orders
ORDER BY order_date DESC




/*    ********************* CODING ORDER ***************

SELECT > FROM > WHERE > GROUP BY > HAVING > ORDER BY

*/

/*     ********************* EXECUTION ORDER *************

FROM > WHERE > GROUP BY > HAVING > SELECT DISTINCT > ORDER BY > TOP

*/





-- ************** STATIC VALUES IN SQL ***********************
SELECT 1234 as static_number
SELECT 'Hello' as static_string



-- ************************* TEMPORARY VALUES IN TABLES ****************
SELECT 
	id,
	country,
	score,
	'temporary string value' as temp_value
FROM customers