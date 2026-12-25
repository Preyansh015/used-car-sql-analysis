-- Q1. Which company has the most cars for sale?
SELECT company,COUNT(*) AS TotalCars
FROM Cars_Clean
GROUP BY company
ORDER BY TotalCars DESC;

-- Q2. Which cars are priced higher than the average car price?
SELECT name, Price
FROM Cars_Clean
WHERE Price > (SELECT AVG(Price) FROM Cars_Clean);

-- Q3. How old is each car today?
SELECT name, year,( YEAR(GETDATE()) - year) AS CarAge
FROM Cars_Clean
ORDER BY CarAge DESC;

-- Q4. What are the 5 most expensive cars?
SELECT TOP 5 name, price
FROM Cars_Clean
ORDER BY Price DESC;

-- Q5. What is the most expensive car from each company?
WITH mec AS (
SELECT name, company,price,
ROW_NUMBER() OVER( PARTITION BY Company ORDER BY Price DESC) AS MostExpensive
FROM Cars_Clean
)
SELECT name,company, price
FROM mec
WHERE MostExpensive =1;

-- Q6. What is the average price for each fuel type?
SELECT fuel_type, AVG(Price) AS AvgPrice
FROM Cars_Clean
GROUP BY fuel_type;

-- Q7. Which 3 companies have the highest average price (10 or more cars only)?
WITH x AS (
SELECT company, COUNT(*) AS CarsCount
FROM Cars_Clean
GROUP BY company
HAVING COUNT(*) >=10 
)
SELECT TOP 3 a.company, AVG(c.price) AS AvgPrice
FROM Cars_Clean c
JOIN x a
ON c.company = a.company
GROUP BY a.company
ORDER BY  AvgPrice DESC;

-- Q8. How many cars are 0-5, 6-10 and 11+ years old, and what is their average price?
WITH car_age AS (
SELECT name, price,
CASE
WHEN ( YEAR(GETDATE()) - year) BETWEEN 0 AND 5 THEN '0-5 Years'
WHEN ( YEAR(GETDATE()) - year) BETWEEN 6 AND 10 THEN '6-10 Years'
WHEN (YEAR(GETDATE()) - year) >= 11 THEN '11+ Years'
ELSE 'Unknown'
END AS AgeGroup
FROM Cars_Clean
)
SELECT AgeGroup, COUNT(AgeGroup) AS CarCount,
AVG(Price) AS AvgPrice
FROM car_age
GROUP BY AgeGroup;

-- Q9. Which companies have more than 20 cars?
SELECT company, COUNT(*) AS CarCount
FROM Cars_Clean
GROUP BY company
HAVING COUNT(*) > 20
ORDER BY CarCount DESC;

-- Q10. Which cars cost more than their own company's average price?
SELECT name, company, price FROM Cars_Clean c1
WHERE price > (SELECT AVG(price) FROM Cars_Clean c2
WHERE c2.company = c1.company);

-- Q11. How does the average price change from one model year to the next?
WITH y AS (
SELECT year, AVG(Price) AS AvgPrice 
FROM Cars_Clean 
GROUP BY year
)
SELECT year, AvgPrice,
LAG(AvgPrice) OVER (ORDER BY year) AS PrevPrice,
AvgPrice - LAG(AvgPrice) OVER (ORDER BY year) AS PriceChange
FROM y;

-- Q12. What is the second highest price?
SELECT DISTINCT price
FROM Cars_Clean
ORDER BY price DESC
OFFSET 1 ROWS FETCH NEXT 1 ROWS ONLY;

-- Q13. If each car was bought on 1 January of its model year, how many months old is it?
SELECT name, year,
DATEDIFF(month, DATEFROMPARTS(year, 1, 1), GETDATE()) AS MonthsOld
FROM Cars_Clean;

-- Q14. How do cars rank by price within each company?
SELECT name,company, price,
DENSE_RANK()  OVER( PARTITION BY company ORDER BY price DESC) AS CarRank
FROM Cars_Clean;

-- Q15. Which fuel types have average km higher than the overall average km?
SELECT fuel_type, AVG(kms_driven) AS AvgKm
FROM Cars_Clean
GROUP BY fuel_type
HAVING AVG(kms_driven) > (SELECT AVG(kms_driven) FROM Cars_Clean)
ORDER BY Avgkm DESC;
