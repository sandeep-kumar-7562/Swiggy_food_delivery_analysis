use swiggy_delivery_question;

select * from swiggy_cleaned;

-- Q1. Top restaurants by number of orders
SELECT restaurant, COUNT(*) AS total_orders
FROM swiggy_cleaned
GROUP BY restaurant
ORDER BY total_orders DESC;

-- Q2. Top restaurants by average rating
SELECT restaurant, AVG(avg_ratings) AS avg_rating
FROM swiggy_cleaned
GROUP BY restaurant
ORDER BY avg_rating DESC;

-- Q3. Restaurants with fastest delivery
SELECT restaurant, AVG(delivery_time) AS avg_delivery_time
FROM swiggy_cleaned
GROUP BY restaurant
ORDER BY avg_delivery_time asc;

-- Q4. Restaurants with highest price
SELECT restaurant, AVG(price) AS avg_price
FROM swiggy_cleaned
GROUP BY restaurant
ORDER BY avg_price DESC; 

-- Q5. Average delivery time
SELECT AVG(delivery_time) AS average_delivery_time
FROM swiggy_cleaned;

-- Q6. Fastest delivery area
SELECT area, AVG(delivery_time) AS avg_delivery_time
FROM swiggy_cleaned
GROUP BY area
ORDER BY avg_delivery_time asc;

-- Q7. Slowest delivery area
SELECT area, AVG(delivery_time) AS avg_delivery_time
FROM swiggy_cleaned
GROUP BY area
ORDER BY avg_delivery_time DESC;

-- Q8. Delivery time by city
SELECT city, AVG(delivery_time) AS avg_delivery_time
FROM swiggy_cleaned
GROUP BY city;

-- Q9 Average price per city
SELECT city, AVG(price) AS avg_price
FROM swiggy_cleaned
GROUP BY city;

-- Q10. Most expensive restaurants
SELECT restaurant, AVG(price) AS avg_price
FROM swiggy_cleaned
GROUP BY restaurant
ORDER BY avg_price DESC;

-- Q11. Price vs Rating
SELECT restaurant, price, avg_ratings
FROM swiggy_cleaned
ORDER BY price DESC;

-- Q12.Most popular food type
SELECT food_type, COUNT(*) AS total_orders
FROM swiggy_cleaned
GROUP BY food_type
ORDER BY total_orders DESC;

-- Q13. Highest rated food type
SELECT food_type, AVG(avg_ratings) AS avg_rating
FROM swiggy_cleaned
GROUP BY food_type
ORDER BY avg_rating DESC;

-- Q14. Food type with highest delivery time
SELECT food_type, AVG(delivery_time) AS avg_delivery_time
FROM swiggy_cleaned
GROUP BY food_type
ORDER BY avg_delivery_time DESC;

-- Q15. Orders per area
SELECT area, COUNT(*) AS total_orders
FROM swiggy_cleaned
GROUP BY area
ORDER BY total_orders DESC;
 
 SELECT USER();
 








