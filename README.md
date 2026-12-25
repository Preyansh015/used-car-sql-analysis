<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=B91C1C&height=200&section=header&text=Used%20Car%20SQL%20Analysis&fontSize=42&fontColor=ffffff&animation=fadeIn" width="100%" alt="Used Car SQL Analysis"/>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=22&pause=1000&color=B91C1C&center=true&vCenter=true&width=600&lines=Cleaning+messy+data+with+SQL;892+raw+rows+%E2%86%92+724+clean+rows;15+business+questions+answered" alt="Typing animation"/>

![MS SQL Server](https://img.shields.io/badge/MS%20SQL%20Server-CC2927?style=for-the-badge)
![Data Cleaning](https://img.shields.io/badge/Data%20Cleaning-1F2937?style=for-the-badge)
![Data Analysis](https://img.shields.io/badge/Data%20Analysis-2563EB?style=for-the-badge)

</div>

## 🚗 About the Project
I cleaned and analysed used car listings in MS SQL Server to study prices, companies, car age, fuel types and km driven.

## 📊 Dataset
`quikr_car.csv`: 892 rows and 6 columns (`name`, `company`, `year`, `Price`, `kms_driven`, `fuel_type`).

## 🧹 Data Cleaning

| Step | Rows left |
|---|---|
| Raw data | 892 |
| Removed "Ask For Price" rows | 857 |
| Removed bad km rows | 817 |
| Removed missing fuel type | 816 |
| Removed duplicates | **724** |

I also removed commas and "kms" text, and changed `Price`, `kms_driven` and `year` to `INT`.

## 🛠️ SQL Skills Used
Aggregations, joins, subqueries, CTEs, window functions and date functions.

## 💡 Key Insights
- Maruti has the most listings (202).
- Audi has the highest average price among companies with 10+ cars.
- Diesel cars average about ₹5.16 lakh, and Petrol cars about ₹3.08 lakh.
- Cars aged 6–10 years average more than cars aged 11+ years.

> Note: these are listing prices. The highest value (₹85 lakh, Mahindra XUV500 W6) looks like a data entry error and can affect some averages.

## 📁 Files
| File | What is inside |
|---|---|
| [01_data_cleaning.sql](01_data_cleaning.sql) | Cleaning queries |
| [02_analysis.sql](02_analysis.sql) | 15 business questions |
| [Project report (PDF)](Used_Car_SQL_Project_Preyansh_Raut.pdf.pdf) | Queries, outputs and insights |
| [quikr_car.csv](quikr_car.csv) | Raw dataset |

## ▶️ How to Run
1. Run the `CREATE DATABASE` line from `01_data_cleaning.sql`.
2. Import `quikr_car.csv` as a table named `Cars`, with all columns as `NVARCHAR(255)`.
3. Run the rest of `01_data_cleaning.sql`, then `02_analysis.sql`, one block at a time.

## 👤 Author
**Preyansh Raut**
[GitHub](https://github.com/Preyansh015)

<img src="https://capsule-render.vercel.app/api?type=waving&color=B91C1C&height=100&section=footer" width="100%" alt=""/>
