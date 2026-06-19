# 📊 Data Analytics & Visualization — Full Curriculum

![Data Analytics Banner](https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExcDd3bWZwdWZiNWZkNW5yNW95aWZxbzJ5dWZwbzVneTVuaGpsMGN4ZiZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/qgQUggAC3Pfv687qPC/giphy.gif)

> **Learn to query, model, and visualize data like a pro using Microsoft SQL Server & Power BI.**  
> This course covers everything from creating your first database to building stunning interactive dashboards.

---

## 📚 Table of Contents

- [🗄️ Module 1 — Microsoft SQL Server (MSSQL)](#️-module-1--microsoft-sql-server-mssql)
  - [Day 1 — Introduction to MSSQL & SSMS](#-day-1--introduction-to-mssql--ssms)
  - [Day 2 — Aggregates, Subqueries & Views](#-day-2--aggregates-ordering-subqueries--views)
  - [Day 3 — Data Modeling, Normalization & ERDs](#-day-3--data-modeling-normalization--erds)
  - [Day 4 — Stored Procedures](#-day-4--stored-procedures)
- [📈 Module 2 — Power BI Visualizations](#-module-2--power-bi-visualizations)
- [🛠️ Tools & Setup](#️-tools--setup)
- [📁 Folder Structure](#-folder-structure)

---

## 🗄️ Module 1 — Microsoft SQL Server (MSSQL)

![SQL Banner](https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExYW95aGd3dWk3aTQ3eTZjcWp6NzNqdHBhYWFidXBrOWV3ZnlqcnZwbyZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/vISmwpBJUNYzukTnVx/giphy.gif)

> SQL (Structured Query Language) is the universal language for working with databases.  
> Using **Microsoft SQL Server** and **SQL Server Management Studio (SSMS)**, over **4 days** you'll go from creating your first table to writing advanced Stored Procedures.

---

### 📅 Day 1 — Introduction to MSSQL & SSMS

> **Goal:** Get comfortable with Microsoft SQL Server, SSMS, databases, tables, and basic queries.

![Database GIF](https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExNW56aGw0Nmx0NXFkeXA3azJlMDVmeXVzNXVha2ZudGlhcXh6b2l3bSZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/l3vRfNA1p9UrMKSOS/giphy.gif)

| # | Activity | Type | What You'll Learn |
|---|----------|------|-------------------|
| 01 | 🏁 Creating a Database | Everyone Do | Launch **SQL Server Management Studio (SSMS)** and create your very first MSSQL database |
| 02 | 📋 Creating Tables | Instructor Demo | Learn `CREATE TABLE` syntax, column data types, and MSSQL-specific conventions |
| 03 | 🏙️ Creating Tables — Cities | Student Practice | Build a `cities` table, insert data, and run `SELECT` queries with `WHERE`, `AND` filters |
| 04 | 🔑 Values & Unique Constraints | Instructor Demo | Understand `UNIQUE`, `NOT NULL`, and data integrity constraints in MSSQL |
| 05 | 🆔 Making and Using an ID | Student Practice | Add `IDENTITY` primary keys; practice deleting duplicates and updating rows |
| 06 | 📥 Importing Data | Instructor Demo | Import CSV files using SSMS **Import Flat File Wizard** or `sqlcmd` |
| 07 | 🔍 Hide and Seek | Student Practice | Use `WHERE`, `OR`, and text filters to find specific records in a word-association dataset |
| 08 | ✏️ CRUD Operations | Student Practice | Master **C**reate, **R**ead, **U**pdate, **D**elete on a real GlobalFirePower dataset |
| 09 | 🔗 Joins | Instructor Demo | Learn `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN` with Tennis ATP data |
| 10 | 🏀 Joining the NBA | Student Practice | Build an NBA database with two tables and write JOIN queries to produce player stats reports |

**Key Concepts Covered:**
- ✅ Microsoft SQL Server & SSMS setup
- ✅ Creating databases & tables in MSSQL
- ✅ Data types (`VARCHAR`, `INT`, `BIT`, `DECIMAL`, `DATE`)
- ✅ Primary keys (`IDENTITY`) & unique constraints
- ✅ `SELECT`, `WHERE`, `AND`, `OR`
- ✅ `INSERT`, `UPDATE`, `DELETE`
- ✅ Importing CSV data via SSMS or `sqlcmd`
- ✅ `JOIN` operations

---

### 📅 Day 2 — Aggregates, Ordering, Subqueries & Views

> **Goal:** Write powerful queries that summarize and analyze data.

![Aggregates GIF](https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExNWFxNTZ0OGZ0bHZ6eW14YTd4dDhld3JpMTg0ZGhkMXFvM2NldXhsbyZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3oKIPEqDGUULpEU0aQ/giphy.gif)

| # | Activity | Type | What You'll Learn |
|---|----------|------|-------------------|
| 01 | 📥 Import Data | Everyone Do | Set up the `pagila` film rental database for the day's exercises |
| 02 | 📊 Aggregates | Instructor Demo | Learn `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` and `GROUP BY` |
| 03 | 🎬 Gregarious Aggregates | Student Practice | Analyze rental rates, replacement costs, and movie lengths by rating using aggregate functions |
| 04 | 🔠 Order By | Instructor Demo | Sort results with `ORDER BY ASC/DESC` and combine with aggregates |
| 05 | 🎞️ Movies Ordered By | Student Practice | Rank actors, average rental durations by rating, and top replacement costs |
| 06 | 🔎 Subqueries | Instructor Demo | Learn how to nest one query inside another |
| 07 | 🏙️ Subqueries Practice | Student Practice | Write subqueries to find cities, districts, and customers using nested `SELECT` statements |
| 08 | 👁️ Create Views | Instructor Demo | Learn how to create reusable `VIEW` objects from complex queries |
| 09 | 🏨 A View with a Roomful of Queries | Student Practice | Join tables, create a `title_count` view, and query it to find films with exactly 7 copies |
| 10 | 🔁 Revisit Subqueries | Instructor Demo | Advanced subquery patterns and optimization tips |
| 11 | ⛏️ Mine the Subquery | Student Practice | Find actors in specific films and titles rented by specific employees using nested subqueries |

**Key Concepts Covered:**
- ✅ Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- ✅ `GROUP BY` and `HAVING`
- ✅ `ORDER BY` with `ASC` / `DESC`
- ✅ `ROUND` and column aliases
- ✅ Subqueries (nested `SELECT`)
- ✅ Creating and querying `VIEW`s

---

### 📅 Day 3 — Data Modeling, Normalization & ERDs

> **Goal:** Design professional, well-structured relational databases.

![ERD GIF](https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExaGR1eDdnMzFybWR5dXkxcmFldzZsbXdwMzRoeXoyaWVncGp5aWsyZiZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/26tn33aiTi1jkl6H6/giphy.gif)

| # | Activity | Type | What You'll Learn |
|---|----------|------|-------------------|
| 01 | 📐 Data Normalization | Instructor Demo | Understand 1NF, 2NF, and 3NF normalization rules |
| 02 | 🐾 Pet Normalizer | Student Practice | Normalize a pets dataset step by step through all 3 normal forms |
| 03 | 🔑 Foreign Keys | Instructor Demo | Learn how foreign keys link tables and enforce referential integrity |
| 04 | 🧩 Foreign Keys Practice | Student Practice | Build `customer`, `customer_email`, and `customer_phone` tables linked by foreign keys |
| 05 | 🔗 Data Relationships | Instructor Demo | Explore one-to-one, one-to-many, and many-to-many relationships |
| 06 | 🎓 Data Modeling | Student Practice | Design a university registrar database with `student`, `course`, and junction tables |
| 07 | 🗺️ ERD | Instructor Demo | Learn to read and create Entity Relationship Diagrams (ERDs) |
| 08 | 🏋️ Designing an ERD (Part I) | Paired Activity | Design a gym database ERD — first conceptual, then logical with data types and keys |
| 09 | 🏋️ Designing an ERD (Part II) | Paired Activity | Finalize the ERD and translate it into working SQL schema |
| 10 | 🔀 Unions | Instructor Demo | Learn `UNION` and `UNION ALL` to combine results from multiple queries |
| 11 | 🔀 Unions Practice | Student Practice | Count rows across tables and find customers from London using `UNION` and `UNION ALL` |

**Key Concepts Covered:**
- ✅ Data normalization (1NF → 2NF → 3NF)
- ✅ Foreign keys and referential integrity
- ✅ One-to-many and many-to-many relationships
- ✅ Junction/bridge tables
- ✅ Entity Relationship Diagrams (ERDs)
- ✅ `UNION` and `UNION ALL`

---

---

### 📅 Day 4 — Stored Procedures

> **Goal:** Write reusable, parameterized T-SQL programs that encapsulate business logic.

![Stored Procedures GIF](https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExbzE2dWgxaThqbm80cnZvaGJ0eHRzNm51NjJhbzE4dno4eTNpZm1iMSZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/LaVp0AyqR5bGsC5Cbm/giphy.gif)

| # | Topic | Type | What You'll Learn |
|---|-------|------|-------------------|
| 01 | 🏗️ Intro to Stored Procedures | Instructor Demo | Understand what a stored procedure is and why it's used in MSSQL |
| 02 | 📝 Basic Stored Procedure | Instructor Demo | Write your first `CREATE PROCEDURE` and execute it with `EXEC` |
| 03 | 🎯 Parameterized Procedures | Instructor Demo | Add `@parameters` (input & output) to make procedures dynamic |
| 04 | 🔄 Modifying & Dropping Procedures | Instructor Demo | Use `ALTER PROCEDURE` and `DROP PROCEDURE` to manage procedures |
| 05 | 🔀 Control Flow in T-SQL | Instructor Demo | Add logic using `IF/ELSE`, `WHILE` loops, and `BEGIN...END` blocks |
| 06 | 🧩 Stored Procedure Practice | Student Practice | Write a stored procedure that filters and returns data based on user input |
| 07 | 🔁 Stored Procedures with Transactions | Instructor Demo | Use `BEGIN TRANSACTION`, `COMMIT`, and `ROLLBACK` inside procedures |
| 08 | 🛡️ Error Handling | Instructor Demo | Use `TRY...CATCH` blocks to handle errors gracefully in T-SQL |
| 09 | 🏆 Capstone — Build a Procedure | Student Practice | Build a complete stored procedure using joins, parameters, control flow, and error handling |

**Key Concepts Covered:**
- ✅ `CREATE PROCEDURE`, `ALTER PROCEDURE`, `DROP PROCEDURE`
- ✅ `EXEC` / `EXECUTE` to run procedures
- ✅ Input and output `@parameters`
- ✅ `IF / ELSE` and `WHILE` control flow
- ✅ `BEGIN TRANSACTION`, `COMMIT`, `ROLLBACK`
- ✅ `TRY...CATCH` error handling
- ✅ Reusable, modular T-SQL programming

---

### 🧠 MSSQL Skills Summary

```
Course Progress:
┌─────────────────────────────────────────────────────────────────────┐
│  Day 1 │ MSSQL Setup → Tables → CRUD → Imports → Joins            │
│  Day 2 │ Aggregates → Sorting → Subqueries → Views                │
│  Day 3 │ Normalization → Foreign Keys → Relationships → ERDs      │
│  Day 4 │ Stored Procedures → Parameters → Transactions → T-SQL    │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 📈 Module 2 — Power BI Visualizations

![Power BI Coming Soon](https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExcWl1aGhmd3N6dndsMnp3aGhiNmI3Nmx2NHVybHpmajBqcXYzY3RjeiZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3o7btQ8jDTPGDmVsrm/giphy.gif)

> 🚧 **Coming Soon!**  
> Power BI content is currently being developed.  
> This module will cover:

| Topic | Description |
|-------|-------------|
| 📥 Connecting Data Sources | Import from Excel, CSV, SQL databases, and APIs |
| 🔄 Power Query & ETL | Clean, transform, and shape data before loading |
| 📊 Building Visualizations | Bar charts, line graphs, maps, KPIs, and more |
| 🧮 DAX Formulas | Write calculated columns and measures |
| 🗂️ Data Modeling in Power BI | Create relationships between tables in the model view |
| 📋 Building Dashboards | Design interactive, filterable dashboards |
| 🌐 Publishing & Sharing | Publish reports to Power BI Service and share with teams |

---

## 🛠️ Tools & Setup

### Required Software

| Tool | Purpose | Download |
|------|---------|---------|
| 🪟 **Microsoft SQL Server** | Database engine | [microsoft.com/sql-server](https://www.microsoft.com/en-us/sql-server/sql-server-downloads) |
| 🖥️ **SQL Server Management Studio (SSMS)** | GUI for MSSQL | [aka.ms/ssmsfullsetup](https://aka.ms/ssmsfullsetup) |
| 📊 **Power BI Desktop** | Data visualization | [powerbi.microsoft.com](https://powerbi.microsoft.com/desktop/) |
| 📝 **VS Code** | Code editor | [code.visualstudio.com](https://code.visualstudio.com/) |

### Recommended VS Code Extensions

| Extension | Purpose |
|-----------|---------|
| 🔵 SQLTools | Run SQL queries from VS Code |
| 🟡 Rainbow CSV | Color-coded CSV file viewing |
| 🟣 Markdown Preview | Preview README files |

---

## 📁 Folder Structure

```
DataAnalytics and Visualization/
│
├── 📄 readme.md                  ← You are here!
│
├── 🗄️ SQL/
│   ├── 1/  Activities/           ← Day 1: SQL Foundations
│   ├── 2/  Activities/           ← Day 2: Advanced Queries
│   ├── 3/  Activities/           ← Day 3: Data Modeling & ERDs
│   └── Supplemental/             ← MSSQL Troubleshooting Guide
│
└── 📊 powerBI/                   ← Coming Soon!
```

> Each activity folder contains:
> - 📖 `README.md` — Instructions for the activity
> - ✅ `Solved/` — Completed solution files
> - 🧩 `Unsolved/` — Starter files for practice
> - 📂 `Resources/` — CSV and data files (where applicable)

---

## 🚀 Getting Started

1. **Install Microsoft SQL Server** using the links above
2. **Install SQL Server Management Studio (SSMS)** and connect to your SQL Server instance
3. **Navigate to** `SQL/1/Activities/01-Evr_Creating_a_Database`
4. **Follow the README** in each activity folder
5. **Try the `Unsolved/` version first**, then check `Solved/` if needed
6. If you hit import issues, check the `Supplemental/MSSQL_troubleshooting_guide.md`

---

> 💡 **Tip:** Work through activities in order — each one builds on the last!  
> 💬 **Stuck?** Check the `Supplemental/MSSQL_troubleshooting_guide.md` for help.

---

*Last updated: June 2026*

---

**Dany Koudede**  
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Dany%20Koudede-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/dany-koudede-1152611a5/)

© 2026 Dany Koudede. All rights reserved.
