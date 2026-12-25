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