<div align="center">

<!-- Animated Header Banner (save as assets/header-animation.svg or use a GitHub Actions / SVG generator) -->
<img src="./assets/header-animation.svg" alt="Used Car SQL Analysis Banner" width="100%" />

# Used Car Data Analysis Using MS SQL Server

[![SQL Server](https://img.shields.io/badge/MS%20SQL%20Server-T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/en-us/sql-server)
[![Dataset](https://img.shields.io/badge/Dataset-quikr__car.csv-0A66C2?style=for-the-badge&logo=googlesheets&logoColor=white)](#dataset--data-cleaning)
[![Raw Rows](https://img.shields.io/badge/Raw%20Rows-892-6E7781?style=for-the-badge)](#data-cleaning-pipeline)
[![Clean Rows](https://img.shields.io/badge/Clean%20Rows-724-2EA043?style=for-the-badge)](#data-cleaning-pipeline)
[![Queries](https://img.shields.io/badge/Business%20Queries-15-8957E5?style=for-the-badge)](#animated-query--output-showcase)

<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=18&pause=1200&color=2EA043&center=true&vCenter=true&repeat=true&width=760&lines=End-to-End+T-SQL+Data+Cleaning+%26+EDA;892+Messy+Listings+%E2%86%92+724+Clean+Records;CTEs%2C+Subqueries%2C+Joins+%26+Window+Functions;15+Business+Questions+%2B+Output+Animations" alt="Typing SVG" />
</p>

**Author:** Preyansh Raut &nbsp;|&nbsp; **Repository:** `used-car-sql-analysis`

</div>

---

## Animated Pipeline & Output Overview

<div align="center">

| Pipeline Stage | Output Animation | Output Image |
| :---: | :---: | :---: |
| **ETL & Cleaning Flow** | <img src="./assets/cleaning-pipeline.svg" alt="Cleaning Pipeline Animation" width="260" /> | <img src="./assets/cleaning-summary.png" alt="Cleaning Summary" width="260" /> |
| **Query Output Reel** | <img src="./assets/outputs-reel.gif" alt="Query Outputs Animated Reel" width="260" /> | <img src="./assets/dashboard-preview.png" alt="Dashboard Preview" width="260" /> |

</div>

---

## Dataset & Data Cleaning

- **Source File:** `quikr_car.csv` (**892 rows**, **6 columns**: `name`, `company`, `year`, `Price`, `kms_driven`, `fuel_type`)
- **Strategy:** Preserved raw `Cars` table and materialized `Cars_Clean` after type-safe T-SQL cleaning.

| Cleaning Step | Rows Removed / Updated | Remaining Rows |
| :--- | :---: | :---: |
| Raw Import (`Cars`) | Baseline | **892** |
| Filter non-numeric `Price` (`Ask For Price`) | -35 | **857** |
| Remove bad/missing `kms_driven` (`Petrol`, `NULL`) | -40 | **817** |
| Remove missing `fuel_type` | -1 | **816** |
| Deduplicate via `ROW_NUMBER()` (`Dup` CTE) | -92 | **724** |

<details>
<summary><b>Click to expand: Database Setup & Data Cleaning SQL Script</b></summary>

```sql
-- Create the database
CREATE DATABASE CarProject;
USE CarProject;

-- ===============================================
-- Data Cleaning
-- Imported all columns as text because Price has
-- words like "Ask For Price" and commas, and
-- kms_driven has "kms". Number type would lose data.
-- I cleaned them first, then changed the type.
-- ===============================================

-- Look at the raw data
SELECT * FROM Cars;

-- Total rows: 892
SELECT COUNT(*) FROM Cars;

-- Find prices that are not numbers (35 rows say "Ask For Price")
SELECT Price
FROM Cars
WHERE TRY_CAST(REPLACE(Price, ',', '') AS INT) IS NULL;

-- Make a clean copy with only numeric prices (857 rows left)
SELECT *
INTO Cars_Clean
FROM Cars
WHERE TRY_CAST(REPLACE(Price, ',', '') AS INT) IS NOT NULL;

SELECT COUNT(*) FROM Cars_Clean;

-- Clean Price and cast to INT
UPDATE Cars_Clean SET Price = REPLACE(Price, ',', '');
ALTER TABLE Cars_Clean ALTER COLUMN Price INT;

-- Inspect & clean kms_driven (40 rows removed -> 817 rows left)
SELECT DISTINCT kms_driven FROM Cars_Clean;
SELECT * FROM Cars_Clean WHERE kms_driven = 'Petrol' OR kms_driven IS NULL;
DELETE FROM Cars_Clean WHERE kms_driven = 'Petrol' OR kms_driven IS NULL;
SELECT COUNT(*) FROM Cars_Clean;

UPDATE Cars_Clean SET kms_driven = REPLACE(REPLACE(kms_driven, ',', ''), 'kms', '');
ALTER TABLE Cars_Clean ALTER COLUMN kms_driven INT;

-- Validate & cast year to INT
SELECT [year] FROM Cars_Clean WHERE TRY_CAST([YEAR] AS INT) IS NULL;
ALTER TABLE Cars_Clean ALTER COLUMN Year INT;

-- Clean fuel_type
SELECT fuel_type, COUNT(*) FROM Cars_Clean GROUP BY fuel_type;
DELETE FROM Cars_Clean WHERE fuel_type IS NULL;

-- Identify & remove duplicates (92 removed -> 724 clean rows)
SELECT name, company, year, Price, kms_driven, fuel_type, COUNT(*) AS total
FROM Cars_Clean
GROUP BY name, company, year, Price, kms_driven, fuel_type
HAVING COUNT(*) > 1;

WITH Dup AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY name, company, year, Price, kms_driven, fuel_type
               ORDER BY name
           ) AS rn
    FROM Cars_Clean
)
DELETE FROM Dup WHERE rn > 1;

-- Final clean data: 724 rows
SELECT COUNT(*) FROM Cars_Clean;
