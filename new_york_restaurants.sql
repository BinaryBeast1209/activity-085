-- Create a table for New York restaurants
CREATE TABLE new_york_restaurants (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    neighborhood VARCHAR(255),
    cuisine_type VARCHAR(255),
    review DECIMAL(2,1),
    price VARCHAR(10),
    health_grade VARCHAR(10)
);

-- Insert some sample data
INSERT INTO new_york_restaurants (id, name, neighborhood, cuisine_type, review, price, health_grade)
VALUES
    (1, 'Restaurant 1', 'Midtown', 'Italian', 4.5, '$$$', 'A'),
    (2, 'Restaurant 2', 'Downtown', 'Chinese', 4.2, '$$', 'B'),
    (3, 'Restaurant 3', 'Chinatown', 'Chinese', 4.8, '$$$', 'A'),
    (4, 'Restaurant 4', 'Midtown', 'Italian', 4.1, '$$$', 'A'),
    (5, 'Restaurant 5', 'Downtown', 'Mexican', 4.6, '$$', 'B'),
    (6, 'Candy Restaurant', 'Chinatown', 'Chinese', 4.3, '$$', 'A'),
    (7, 'Restaurant 7', 'Midtown', 'Italian', 4.9, '$$$', 'A'),
    (8, 'Restaurant 8', 'Downtown', 'Chinese', 4.4, '$$', 'B'),
    (9, 'Restaurant 9', 'Chinatown', 'Chinese', 4.7, '$$$', 'A'),
    (10, 'Restaurant 10', 'Midtown', 'Italian', 4.0, '$$$', NULL);

-- 1. What are the distinct neighborhood
SELECT DISTINCT neighborhood FROM new_york_restaurants;

-- 2. What are the distinct cuisine types?
SELECT DISTINCT cuisine_type FROM new_york_restaurants;

-- 3. Suppose we would like some Chinese takeout. What are our options?
SELECT name FROM new_york_restaurants WHERE cuisine_type = 'Chinese';

-- 4. Return all the restaurants with reviews of 4 and above.
SELECT * FROM new_york_restaurants WHERE review >= 4;

-- 5. Suppose Abbi and Ilana want to have dinner. Return all the restaurants that are Italian and $$$
SELECT * FROM new_york_restaurants WHERE cuisine_type = 'Italian' AND price = '$$$';

-- 6. If you want to find Italian restaurants with exactly three dollar signs:
SELECT * FROM new_york_restaurants WHERE cuisine_type = 'Italian' AND price = '$$$';

-- 7. Your coworker Trey can’t remember the exact name of a restaurant he went to but he knows it contains the word ‘Candy’ in it. Can you find it for him using a query?
SELECT * FROM new_york_restaurants WHERE name LIKE '%Candy%';

-- 8. Let’s order delivery to the house! Find all the close-by spots in Midtown, Downtown or Chinatown
SELECT * FROM new_york_restaurants WHERE neighborhood IN ('Midtown', 'Downtown', 'Chinatown');

-- 9. Find all the health grade pending restaurants (empty values)
SELECT * FROM new_york_restaurants WHERE health_grade IS NULL;

-- 10. Create a Top 4 Restaurants Ranking based on reviews
SELECT * FROM new_york_restaurants ORDER BY review DESC LIMIT 4;