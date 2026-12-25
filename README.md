<div align="center">

<!-- GitHub-Compatible Animated Banner -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0B132B,45:1C2541,100:CC2927&height=230&section=header&text=Used%20Car%20SQL%20Analysis&fontSize=48&fontColor=FFFFFF&fontAlignY=38&desc=End-to-End%20Data%20Cleaning%20%26%20EDA%20in%20MS%20SQL%20Server%20(T-SQL)&descAlignY=60&descSize=18&animation=fadeIn" width="100%" alt="Used Car SQL Analysis Banner" />

<!-- Animated Typing Subtitle -->
<a href="https://github.com/Preyansh015/used-car-sql-analysis">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=19&pause=1100&color=38BDF8&center=true&vCenter=true&repeat=true&width=820&lines=892+Messy+Listings+%E2%86%92+724+Clean+Records;MS+SQL+Server+(T-SQL)+%7C+CTEs+%7C+Subqueries+%7C+Window+Functions;15+Business+Questions+%2B+Full+Output+Tables;Author%3A+Preyansh+Raut+%7C+used-car-sql-analysis" alt="Typing SVG" />
</a>

<br />

<!-- Shields / Badges -->
[![SQL Server](https://img.shields.io/badge/MS%20SQL%20Server-T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/en-us/sql-server)
[![Dataset](https://img.shields.io/badge/Dataset-quikr__car.csv-0284C7?style=for-the-badge&logo=databricks&logoColor=white)](./quikr_car.csv)
[![Raw Rows](https://img.shields.io/badge/Raw%20Rows-892-475569?style=for-the-badge)](#data-cleaning-pipeline)
[![Clean Rows](https://img.shields.io/badge/Clean%20Rows-724-16A34A?style=for-the-badge)](#data-cleaning-pipeline)
[![Queries](https://img.shields.io/badge/Business%20Queries-15-7C3AED?style=for-the-badge)](#all-15-business-questions-queries--outputs)

<br />

**[01_data_cleaning.sql](./01_data_cleaning.sql)** &nbsp;•&nbsp;
**[02_analysis.sql](./02_analysis.sql)** &nbsp;•&nbsp;
**[quikr_car.csv](./quikr_car.csv)** &nbsp;•&nbsp;
**[Project Report PDF](./Used_Car_SQL_Project_Preyansh_Raut.pdf.pdf)**

</div>

---

## Project Overview

**Repository:** `used-car-sql-analysis`  
**Author:** Preyansh Raut  

In this project, I cleaned and analyzed a real-world used car listings dataset (`quikr_car.csv`) in **Microsoft SQL Server (T-SQL)** to answer **15 business questions** about pricing, manufacturers, vehicle age, fuel types, and kilometers driven. By preserving the raw table and applying CTEs, joins, subqueries, and window functions (`ROW_NUMBER`, `DENSE_RANK`, `LAG`), messy listing data was turned into reliable insights for buyers and sellers.

> **Note on GitHub Animations & Images:** GitHub strips `<script>` and CSS keyframe animations inside Markdown. For reliable rendering on GitHub, this README uses **Mermaid flowcharts**, **SVG/Typing badges**, **collapsible output tables**, and optional local `./assets/*.gif` / `./assets/*.png` slots (which you can export from your SQL Server result grids or `Used_Car_SQL_Project_Preyansh_Raut.pdf.pdf`).

---

## Pipeline Architecture (Mermaid)

```mermaid
flowchart LR
    A["quikr_car.csv<br/>892 Rows, 6 Cols"] --> B["Cars Table<br/>Raw Text Import"]
    B --> C["Filter Numeric Price<br/>-35 'Ask For Price'"]
    C --> D["Clean kms_driven<br/>-40 Invalid/NULL"]
    D --> E["Clean fuel_type<br/>-1 NULL"]
    E --> F["Deduplicate CTE<br/>ROW_NUMBER() -92"]
    F --> G["Cars_Clean<br/>724 Clean Rows"]
    G --> H["02_analysis.sql<br/>15 T-SQL Queries"]
