<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F172A,50:1E293B,100:CC2927&height=220&section=header&text=used-car-sql-analysis&fontSize=46&fontColor=FFFFFF&fontAlignY=38&desc=End-to-End%20Data%20Cleaning%20%26%20EDA%20Using%20MS%20SQL%20Server%20(T-SQL)&descAlignY=60&descSize=18&animation=fadeIn" width="100%" alt="used-car-sql-analysis Banner" />

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=18&pause=1100&color=38BDF8&center=true&vCenter=true&repeat=true&width=800&lines=892+Raw+Rows+%E2%86%92+724+Clean+Rows+(Cars_Clean);15+T-SQL+Business+Queries+%2B+Full+Outputs;CTEs%2C+Subqueries%2C+Joins+%26+Window+Functions;Author%3A+Preyansh+Raut+%7C+MS+SQL+Server" alt="Animated Subtitle" />

[![SQL Server](https://img.shields.io/badge/MS%20SQL%20Server-T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/en-us/sql-server)
[![Dataset](https://img.shields.io/badge/Dataset-quikr__car.csv-0284C7?style=for-the-badge&logo=databricks&logoColor=white)](./quikr_car.csv)
[![Rows](https://img.shields.io/badge/892%20Raw-724%20Clean-16A34A?style=for-the-badge)](#data-cleaning)
[![Queries](https://img.shields.io/badge/Queries-15-7C3AED?style=for-the-badge)](#queries--outputs)

</div>

## Project Overview

Cleaned and analyzed `quikr_car.csv` (892 raw rows, 6 columns: `name`, `company`, `year`, `Price`, `kms_driven`, `fuel_type`) in **MS SQL Server (T-SQL)** inside database `CarProject`. Preserved the raw `Cars` table, built the typed `Cars_Clean` table (724 rows), and answered 15 business questions using aggregations, joins, subqueries, CTEs, and window functions (`ROW_NUMBER`, `DENSE_RANK`, `LAG`).

## Data Cleaning (`01_data_cleaning.sql`)

```sql
-- Create the database
CREATE DATABASE CarProject

USE CarProject;

--===============================================
-- Data Cleaning
-- Imported all columns as text because Price has
-- words like "Ask For Price" and commas, and
-- kms_driven has "kms". Number type would lose data.
-- I cleaned them first, then changed the type.
--===============================================

-- Look at the raw data
SELECT * FROM Cars;

-- Total rows: 892
SELECT COUNT(*) FROM Cars;

-- Find prices that are not numbers
-- 35 rows say "Ask For Price"
SELECT Price FROM Cars
WHERE TRY_CAST(REPLACE(Price, ',', '') AS INT) IS NULL;

-- Make a clean copy with only number prices
SELECT * INTO Cars_Clean FROM Cars
WHERE TRY_CAST(REPLACE(Price, ',', '') AS INT) IS NOT NULL;

-- 857 rows left
SELECT COUNT(*) FROM Cars_Clean;

-- Remove commas from Price
UPDATE Cars_Clean SET Price= REPLACE(Price,',', '');

-- Change Price to a number
ALTER TABLE Cars_Clean ALTER COLUMN Price INT;

-- Look at all kms_driven values
SELECT DISTINCT kms_driven FROM Cars_Clean; 

-- Check rows with wrong or missing km
SELECT * FROM Cars_Clean WHERE kms_driven = 'Petrol' OR kms_driven IS NULL;

-- Remove those bad rows
DELETE FROM Cars_Clean WHERE kms_driven = 'Petrol' OR kms_driven IS NULL;

-- 817 rows left (40 removed)
SELECT COUNT(*) FROM Cars_Clean;

-- Remove commas and 'kms' from kms_driven
UPDATE Cars_Clean SET kms_driven = REPLACE(REPLACE(kms_driven, ',', ''), 'kms', '');

-- Change kms_driven to a number
ALTER TABLE Cars_Clean ALTER COLUMN kms_driven INT;

-- Check if any year is not a number (none found)
SELECT [year] FROM Cars_Clean WHERE TRY_CAST([YEAR] AS INT) IS NULL;

-- Change year to a number
ALTER TABLE Cars_Clean ALTER COLUMN Year  INT;

-- Count cars by fuel type
SELECT fuel_type, COUNT(*) FROM Cars_Clean GROUP BY fuel_type;

-- Remove the 1 row with no fuel type
DELETE FROM Cars_Clean WHERE fuel_type IS NULL;

-- Find duplicate rows
SELECT name, company, year, Price, kms_driven, fuel_type, COUNT(*) AS total
FROM Cars_Clean GROUP BY name, company, year, Price, kms_driven, fuel_type HAVING COUNT(*) > 1;

-- Remove duplicates, keep one copy
WITH Dup AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY name, company, year, Price, kms_driven, fuel_type
        ORDER BY name) AS rn
    FROM Cars_Clean)
DELETE FROM Dup WHERE rn > 1;

-- Final clean data: 724 rows
SELECT COUNT(*) FROM Cars_Clean;
