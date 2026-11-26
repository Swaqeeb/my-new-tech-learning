-- SQL Day 8 | Started 24 November; completed 26 November 2026
-- Corrected consolidation of the learner's exercises, not a Workbench export.
-- Individual outputs reviewed in chat; full-script rerun not yet confirmed.
-- Uses historical sample world data, not current population estimates.
USE world;

-- 1. Countries with more than five cities above one million
SELECT country.Name AS CountryName, COUNT(*) AS CityCount
FROM city
INNER JOIN country ON city.CountryCode = country.Code
WHERE city.Population > 1000000
GROUP BY country.Code, country.Name
HAVING CityCount > 5
ORDER BY CityCount DESC;

-- 2. Countries with more than twenty cities above 500000
SELECT country.Name AS CountryName, COUNT(*) AS CityCount
FROM city
INNER JOIN country ON city.CountryCode = country.Code
WHERE city.Population > 500000
GROUP BY country.Code, country.Name
HAVING CityCount > 20
ORDER BY CityCount DESC;

-- 3. Total recorded city population above fifty million
SELECT country.Name AS CountryName, COUNT(*) AS CityCount,
       SUM(city.Population) AS TotalCityPopulation
FROM city
INNER JOIN country ON city.CountryCode = country.Code
GROUP BY country.Code, country.Name
HAVING TotalCityPopulation > 50000000
ORDER BY TotalCityPopulation DESC;

-- 4. Average recorded city population above one million
SELECT country.Name AS CountryName, COUNT(*) AS CityCount,
       AVG(city.Population) AS AverageCityPopulation
FROM city
INNER JOIN country ON city.CountryCode = country.Code
GROUP BY country.Code, country.Name
HAVING AverageCityPopulation > 1000000
ORDER BY AverageCityPopulation DESC;

-- 5. At least one recorded city above eight million
SELECT country.Name AS CountryName, COUNT(*) AS CityCount,
       MAX(city.Population) AS LargestCityPopulation
FROM city
INNER JOIN country ON city.CountryCode = country.Code
GROUP BY country.Code, country.Name
HAVING LargestCityPopulation > 8000000
ORDER BY LargestCityPopulation DESC;

-- 6. Every recorded city above 500000 (no population WHERE filter)
SELECT country.Name AS CountryName,
       MIN(city.Population) AS SmallestCityPopulation, COUNT(*) AS CityCount
FROM city
INNER JOIN country ON city.CountryCode = country.Code
GROUP BY country.Code, country.Name
HAVING SmallestCityPopulation > 500000
ORDER BY SmallestCityPopulation DESC;

-- 7. Combined country summary for more than 100 recorded cities
SELECT country.Name AS CountryName,
       COUNT(*) AS CityCount,
       SUM(city.Population) AS TotalCityPopulation,
       AVG(city.Population) AS AverageCityPopulation,
       MAX(city.Population) AS LargestCityPopulation,
       MIN(city.Population) AS SmallestCityPopulation
FROM city
INNER JOIN country ON city.CountryCode = country.Code
GROUP BY country.Code, country.Name
HAVING CityCount > 100
ORDER BY TotalCityPopulation DESC;
