-- SQL Day 9 | 29 November 2026
-- Corrected consolidated practice: table aliases and ROUND.
USE world;

-- 1. More than 100 recorded cities; sort by total city population.
SELECT co.Name AS CountryName,
       COUNT(*) AS CityCount,
       SUM(c.Population) AS TotalCityPopulation
FROM city AS c
INNER JOIN country AS co ON c.CountryCode = co.Code
GROUP BY co.Code, co.Name
HAVING CityCount > 100
ORDER BY TotalCityPopulation DESC;

-- 2. Count cities above one million; keep groups with more than five.
SELECT co.Name AS CountryName, COUNT(*) AS CityCount
FROM city AS c
INNER JOIN country AS co ON c.CountryCode = co.Code
WHERE c.Population > 1000000
GROUP BY co.Code, co.Name
HAVING CityCount > 5
ORDER BY CityCount DESC;

-- 3. Average over ALL recorded cities in each country.
SELECT co.Name AS CountryName,
       AVG(c.Population) AS AverageCityPopulation
FROM city AS c
INNER JOIN country AS co ON c.CountryCode = co.Code
GROUP BY co.Code, co.Name
HAVING AverageCityPopulation > 1000000
ORDER BY AverageCityPopulation DESC;

-- 4. Rounded display; apply the threshold to the unrounded average.
SELECT co.Name AS CountryName,
       ROUND(AVG(c.Population), 2) AS AverageCityPopulation
FROM city AS c
INNER JOIN country AS co ON c.CountryCode = co.Code
GROUP BY co.Code, co.Name
HAVING AVG(c.Population) > 1000000
ORDER BY AverageCityPopulation DESC;

-- 5. Final exercise: count and rounded average, more than 100 cities.
SELECT co.Name AS CountryName,
       COUNT(*) AS CityCount,
       ROUND(AVG(c.Population), 2) AS AverageCityPopulation
FROM city AS c
INNER JOIN country AS co ON c.CountryCode = co.Code
GROUP BY co.Code, co.Name
HAVING CityCount > 100
ORDER BY AverageCityPopulation DESC;
