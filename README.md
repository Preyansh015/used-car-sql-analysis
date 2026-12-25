<div align="center">

<!-- Animated Header Banner -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F172A,50:1E293B,100:CC2927&height=220&section=header&text=Used%20Car%20SQL%20Analysis&fontSize=46&fontColor=FFFFFF&fontAlignY=38&desc=End-to-End%20Data%20Cleaning%20%26%20EDA%20Using%20MS%20SQL%20Server&descAlignY=58&descSize=19&animation=fadeIn" width="100%" alt="Used Car SQL Analysis Banner" />

<!-- Animated Typing Subtitle -->
<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=18&pause=1200&color=2EA043&center=true&vCenter=true&repeat=true&width=780&lines=892+Messy+Listings+%E2%86%92+724+Clean+Records;T-SQL+Data+Cleaning+%7C+CTEs+%7C+Window+Functions+%7C+Subqueries;15+Business+Questions+with+Full+Query+Outputs;Author%3A+Preyansh+Raut+%7C+Repo%3A+used-car-sql-analysis" alt="Typing SVG" />
</p>

<!-- Badges -->
[![SQL Server](https://img.shields.io/badge/MS%20SQL%20Server-T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/en-us/sql-server)
[![Dataset](https://img.shields.io/badge/Dataset-quikr__car.csv-0A66C2?style=for-the-badge&logo=googlesheets&logoColor=white)](./quikr_car.csv)
[![Raw Rows](https://img.shields.io/badge/Raw%20Rows-892-6E7781?style=for-the-badge)](#data-cleaning-summary)
[![Clean Rows](https://img.shields.io/badge/Clean%20Rows-724-2EA043?style=for-the-badge)](#data-cleaning-summary)
[![Queries](https://img.shields.io/badge/Business%20Queries-15-8957E5?style=for-the-badge)](#all-15-business-questions-queries--outputs)

<br />

**[Report PDF](./Used_Car_SQL_Project_Preyansh_Raut.pdf.pdf)** &nbsp;•&nbsp; **[Cleaning Script](./01_data_cleaning.sql)** &nbsp;•&nbsp; **[Analysis Script](./02_analysis.sql)** &nbsp;•&nbsp; **[Raw Dataset](./quikr_car.csv)**

</div>

---

## Project Overview

In this project, **Preyansh Raut** cleaned and analyzed a real-world used car listings dataset (`quikr_car.csv`) in **MS SQL Server** to answer **15 business questions** covering pricing, brands, vehicle age, fuel types, and kilometers driven. Using aggregations, joins, subqueries, CTEs, and window functions, messy raw data was transformed into actionable insights for buyers and sellers.

- **Database:** `CarProject`
- **Tables:** `Cars` (raw, untouched) → `Cars_Clean` (cleaned, typed)
- **Columns:** `name`, `company`, `year`, `Price`, `kms_driven`, `fuel_type`

---

## Repository Structure

```text
used-car-sql-analysis/
├── 01_data_cleaning.sql                     # Database setup, type casting & deduplication
├── 02_analysis.sql                          # 15 business questions in T-SQL
├── README.md                                # Project documentation & query outputs
├── Used_Car_SQL_Project_Preyansh_Raut.pdf.pdf  # Full project presentation & screenshots
└── quikr_car.csv                            # Raw used car listings dataset (892 rows)
