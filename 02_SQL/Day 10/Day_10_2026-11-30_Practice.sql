-- SQL Day 10 | 30 November 2026
-- LEFT JOIN, NULL, grouped counts and HAVING

USE world;

-- 1. Keep every country, including those without matching cities.
SELECT co.Name AS CountryName,
       c.Name AS CityName
FROM country AS co
LEFT JOIN city AS c
    ON co.Code = c.CountryCode
ORDER BY co.Name, c.Name;

-- 2. Find countries with no recorded cities.
SELECT co.Name AS CountryName,
       c.Name AS CityName
FROM country AS co
LEFT JOIN city AS c
    ON co.Code = c.CountryCode
WHERE c.ID IS NULL
ORDER BY co.Name;

-- 3. Count recorded cities for every country, including zero.
SELECT co.Name AS CountryName,
       COUNT(c.ID) AS CityCount
FROM country AS co
LEFT JOIN city AS c
    ON co.Code = c.CountryCode
GROUP BY co.Code, co.Name
ORDER BY CityCount ASC, CountryName ASC;

-- 4. Keep only countries with zero recorded cities.
SELECT co.Name AS CountryName,
       COUNT(c.ID) AS CityCount
FROM country AS co
LEFT JOIN city AS c
    ON co.Code = c.CountryCode
GROUP BY co.Code, co.Name
HAVING CityCount = 0
ORDER BY CountryName ASC;

-- 5. Keep countries with zero or one recorded city.
SELECT co.Name AS CountryName,
       COUNT(c.ID) AS CityCount
FROM country AS co
LEFT JOIN city AS c
    ON co.Code = c.CountryCode
GROUP BY co.Code, co.Name
HAVING CityCount = 0 OR CityCount = 1
ORDER BY CityCount ASC, CountryName ASC;