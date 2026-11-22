-- SQL Day 7 | 22 November 2026
-- Corrected consolidation of chat practice, not an original Workbench export.
-- Individual outputs checked with learner; full-script rerun not yet confirmed.
-- Population figures belong to the sample world database, not current statistics.
USE world;

-- Exercise 1: Bangladesh cities above 200000
SELECT city.Name AS CityName, country.Name AS CountryName, city.Population
FROM city
INNER JOIN country ON city.CountryCode = country.Code
WHERE city.Population > 200000 AND country.Name = 'Bangladesh'
ORDER BY city.Population DESC;

-- Exercise 2: Three largest recorded Japanese cities
SELECT city.Name AS CityName, country.Name AS CountryName, city.Population
FROM city
INNER JOIN country ON city.CountryCode = country.Code
WHERE country.Name = 'Japan'
ORDER BY city.Population DESC
LIMIT 3;

-- Exercise 3: Indian cities above 3000000
SELECT city.Name AS CityName, country.Name AS CountryName, city.Population
FROM city
INNER JOIN country ON city.CountryCode = country.Code
WHERE city.Population > 3000000 AND country.Name = 'India'
ORDER BY city.Population DESC;

-- Exercise 4: Countries with more than 100 recorded cities by code
SELECT CountryCode, COUNT(*) AS CityCount
FROM city
GROUP BY CountryCode
HAVING CityCount > 100
ORDER BY CityCount DESC;

-- Exercise 5: Countries with more than 100 recorded cities by name
SELECT city.CountryCode, country.Name AS CountryName, COUNT(*) AS CityCount
FROM city
INNER JOIN country ON city.CountryCode = country.Code
GROUP BY city.CountryCode, country.Name
HAVING CityCount > 100
ORDER BY CityCount DESC;

-- Exercise 6: More than five cities above one million
SELECT city.CountryCode, country.Name AS CountryName, COUNT(*) AS CityCount
FROM city
INNER JOIN country ON city.CountryCode = country.Code
WHERE city.Population > 1000000
GROUP BY city.CountryCode, country.Name
HAVING CityCount > 5
ORDER BY CityCount DESC;

-- Exercise 7: More than ten cities above 500000
SELECT country.Name AS CountryName, COUNT(*) AS CityCount
FROM city
INNER JOIN country ON city.CountryCode = country.Code
WHERE city.Population > 500000
GROUP BY country.Code, country.Name
HAVING CityCount > 10
ORDER BY CityCount DESC;
