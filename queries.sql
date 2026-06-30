-- Query 1: Display restaurants with rating greater than 4

SELECT restaurant_name,
       rating
FROM restaurants
WHERE rating > 4;


-- Query 2: Count the number of restaurants in each area

SELECT area,
       COUNT(*) AS total_restaurants
FROM restaurants
GROUP BY area
ORDER BY total_restaurants DESC;


-- Query 3: Display the top 10 most expensive restaurants

SELECT restaurant_name,
       cost_for_two
FROM restaurants
ORDER BY cost_for_two DESC
LIMIT 10;


-- Query 4: Display areas having more than 5 restaurants

SELECT area,
       COUNT(*) AS total_restaurants
FROM restaurants
GROUP BY area
HAVING COUNT(*) > 5;


-- Query 5: Find restaurants whose names start with 'A'

SELECT restaurant_name
FROM restaurants
WHERE restaurant_name LIKE 'A%';


-- Query 6: Display the average rating and average cost for each cuisine

SELECT cuisine_type,
       COUNT(*) AS total_restaurants,
       ROUND(AVG(rating),2) AS average_rating,
       ROUND(AVG(cost_for_two),2) AS average_cost
FROM restaurants
GROUP BY cuisine_type
HAVING COUNT(*) > 5
ORDER BY average_rating DESC;