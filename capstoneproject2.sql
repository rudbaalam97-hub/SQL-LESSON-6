--create restaurant table 
CREATE TABLE IF NOT EXISTS Restaurant (
  name TEXT,
  neighbour TEXT,
  cuisine TEXT,
  review REAL,
  price TEXT,
  health TEXT
);

-- Insert data
INSERT INTO Restaurant (name, neighbour, cuisine, review, price, health)
VALUES
  ('Peter', 'Brooklyn', 'steak', 4.4, '$$$$', 'A'),
  ('jongro', 'midtown', 'korea', 3.5, '$$', 'A'),
  ('pocha', 'midtown', 'pizza', 4.0, '$$$', 'B'),
  ('lighthouse', 'queens', 'chinese', 3.9, '$', 'A');

-- 1) distinct neighbour
SELECT DISTINCT neighbour
FROM Restaurant;

--2) distinct cuisine types
SELECT DISTINCT cuisine
FROM Restaurant;

--3) Chinese takeout options
SELECT *
FROM Restaurant
WHERE cuisine = 'Chinese';

-- 4) Restaurants with reviews 4 and above
SELECT *
FROM Restaurant
WHERE review >= 4.0;

--5) Italian Restaurants with $$ to $$$
SELECT *
FROM Restaurant
WHERE cuisine = 'Italian'
  AND price IN ('$$', '$$$');

--6) Restaurants with exactly $$$
SELECT *
FROM Restaurant
WHERE price = '$$$';

-- 7) Restaurant name contains "candy"
SELECT *
FROM Restaurant
WHERE name LIKE '%Candy%';

--8) restaurat in midtown, downtown, or chinatown
SELECT *
FROM Restaurant
WHERE neighbour IN ('Midtown', 'Downtown', 'Chinatown');

--9) HEALTH grade pending (empty value)
SELECT *
FROM Restaurant
WHERE health = '' OR health IS NULL;

--10) TOP 4 restaurant based on reviews
SELECT *
FROM Restaurant
ORDER BY review DESC
LIMIT 4;


