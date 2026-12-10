<div align="center">

# 📊 Sales Uplift: Strategy Insights from Multi-Region Retail Data

**An end-to-end analytics project using SQL, Excel and Power BI to support the Q3 sales strategy of a multi-region retail business.**

![Sales Uplift Q3 Strategy Dashboard]
<img width="1201" height="673" alt="Screenshot 2026-12-09 211406" src="https://github.com/user-attachments/assets/5a52e3f2-ddce-4af1-894c-83556c67027a" />

</div>

---

## 📑 Table of Contents

1. [Project Overview](#-project-overview)
2. [Business Problem](#-business-problem)
3. [Dataset](#-dataset)
4. [Tools & Skills](#-tools--skills)
5. [Project Structure](#-project-structure)
6. [SQL Analysis](#-sql-analysis)
7. [Excel Dashboard](#-excel-dashboard)
8. [Power BI Dashboard](#-power-bi-dashboard)
9. [Key Insights](#-key-insights)
10. [Recommendations](#-recommendations)
11. [How to Run](#-how-to-run)
12. [Acknowledgements](#-acknowledgements)
13. [Author](#-author)

---

## 🎯 Project Overview

A retail company sells across four regions (East, West, North, South) through both online and offline channels. The sales manager needs a clear, data-backed view of performance to plan the **Q3 sales strategy**.

This project covers the complete analytics workflow:

| Stage | Tool | What was done |
|---|---|---|
| 1. Data analysis | **MySQL** | Wrote 7 analytical queries on the transaction data |
| 2. Reporting | **Excel** | Built a pivot-based dashboard with KPIs, charts and slicers |
| 3. Visualisation | **Power BI** | Built an interactive dashboard with a sidebar, KPI cards and filters |
| 4. Insights | **Business summary** | Turned the numbers into actionable recommendations |

---

## 💼 Business Problem

The sales manager wants answers to four questions:

1. **Who are the most valuable customers** that should be retained?
2. **Which products and categories** should the team focus on?
3. **How are Online and Offline channels performing**, and where should the company invest?
4. **Which regions need extra marketing support?**

---

## 🗂️ Dataset

**File:** `RetailTransactions.csv`  |  **Rows:** 200,000  |  **Period:** 01 Jul 2024 to 30 Jun 2025 (12 months)

| Column | Description |
|---|---|
| `TransactionID` | Unique ID for every transaction |
| `Date` | Date of purchase (YYYY-MM-DD) |
| `ProductName` | Product sold (30 products) |
| `Category` | Electronics, Clothing, Home & Kitchen, Groceries, Beauty, Sports |
| `Region` | East, West, North, South |
| `SalesChannel` | Online or Offline |
| `Quantity` | Units sold |
| `UnitPrice` | Price per unit (₹) |
| `TotalAmount` | Quantity × UnitPrice (₹) |
| `PaymentMode` | UPI, Credit Card, Net Banking, Cash |
| `CustomerID` | Unique customer identifier (27,469 customers) |

> **Note:** The dataset is synthetically generated for this practical exercise. It contains no missing values, and `TotalAmount = Quantity × UnitPrice` holds for every row.

---

## 🛠️ Tools & Skills

| Tool | Skills demonstrated |
|---|---|
| **MySQL 8.0** | Database & table design, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`, `DATE_FORMAT`, subqueries |
| **Microsoft Excel** | Power Query import, Pivot Tables, Pivot Charts, Slicers, formulas (`SUM`, `COUNTA`, `UNIQUE`, `AVERAGE`) |
| **Power BI Desktop** | Data modelling, DAX measures, KPI cards, slicers, custom layout and branding |
| **Git & GitHub** | Version control and project documentation |

---

## 📁 Project Structure

```
Sales-Uplift-Strategy-Insights/
│
├── README.md
├── Insights.txt
├── assets/
│   └── dashboard.png                                  # Dashboard preview
│
├── Excel/
│   ├── Sales_uplift.xlsx                              # Excel dashboard (pivots + slicers)
│   └── RetailTransactions.csv                         # Source dataset
│
├── MySql/
│   └── Sales_Uplift_Q3_Strategy.sql                   # Schema + analysis queries
│
└── Power BI/
    └── Sales_Uplift_Q3_Strategy_Dashboard.pbix        # Power BI dashboard
```

---

## 🗄️ SQL Analysis

**File:** `MySql/Sales_Uplift_Q3_Strategy.sql`  |  **Database:** `retail_analysis_exam`

The script creates the `RetailTransactions` table, runs a row-count check, and answers the business questions below. It also includes a 20-record sample `INSERT` for quick validation of the queries; the full 200,000-row CSV is loaded using `LOAD DATA` or the Import Wizard (see [How to Run](#-how-to-run)).

| # | Business question | SQL technique |
|---|---|---|
| 1 | Total sales per region for the last quarter (Apr–Jun 2025) | `WHERE … BETWEEN`, `GROUP BY`, `ORDER BY` |
| 2 | Top 5 best-selling products by revenue | `SUM`, `ORDER BY … DESC`, `LIMIT 5` |
| 3 | Monthly sales trend across all regions | `DATE_FORMAT(Date, '%Y-%m')`, `GROUP BY` |
| 4 | Region-wise contribution to total sales (%) | Scalar subquery inside `ROUND(…)` |
| 5 | Online vs Offline sales for every month | `GROUP BY Sales_Month, SalesChannel` |
| 6 | Category-wise monthly sales (rising vs falling) | Multi-column `GROUP BY` |
| 7 | Customers with more than 10 purchases | `COUNT`, `HAVING COUNT(TransactionID) > 10` |

**Example: Region contribution to total sales**

```sql
SELECT
    Region,
    SUM(TotalAmount) AS Region_Sales,
    ROUND(SUM(TotalAmount) * 100 /
          (SELECT SUM(TotalAmount) FROM RetailTransactions), 2) AS Sales_Percentage
FROM RetailTransactions
GROUP BY Region
ORDER BY Sales_Percentage DESC;
```

---

## 📗 Excel Dashboard

**File:** `Excel/Sales_uplift.xlsx`  |  **Sheets:** `Dashboard`, `RetailTransactions`

The data was loaded into Excel with **Power Query** (200,000 rows) and summarised with five pivot tables, each feeding a chart on the Dashboard sheet.

**KPI cards**

| KPI | Formula |
|---|---|
| Total Sales | `=SUM(RetailTransactions[TotalAmount])` |
| Total Transactions | `=COUNTA(RetailTransactions[TransactionID])` |
| Unique Customers | `=COUNTA(UNIQUE(RetailTransactions[CustomerID]))` |
| Average Order Value | `=AVERAGE(RetailTransactions[TotalAmount])` |

**Pivot charts**

| Chart | Purpose |
|---|---|
| Sales by Region | Compare regional performance |
| Top 5 Products | Identify revenue drivers |
| Online vs Offline | Channel distribution |
| Monthly Sales Trend | Track seasonality over 12 months |
| Category Performance by Month | See which categories are rising or falling |

**Slicers:** Month (Date), Region, Sales Channel.

---

## 📈 Power BI Dashboard

**File:** `Power BI/Sales_Uplift_Q3_Strategy_Dashboard.pbix`  |  **Page size:** 1920 × 1080 (single page)

**DAX measures**

```dax
Total Sales          = SUM(RetailTransactions[TotalAmount])
Total Transactions   = COUNTROWS(RetailTransactions)
Unique Customers     = DISTINCTCOUNT(RetailTransactions[CustomerID])
Average Order Value  = DIVIDE([Total Sales], [Total Transactions])
```

**Calculated column**

```dax
Month = FORMAT(RetailTransactions[Date], "YYYY-MM")
```

**Dashboard components**

| Component | Visual | Fields |
|---|---|---|
| KPI cards (4) | Card | Total Sales, Total Transactions, Unique Customers, Average Order Value |
| Sales by Region | Clustered column chart | Region, Total Sales |
| Monthly Sales Trend | Line chart | Month, Total Sales |
| Top 5 Products | Clustered bar chart (Top N filter) | ProductName, Total Sales |
| Category Performance Trend | Line chart | Month, Category, Total Sales |
| Sales Channel Distribution | Donut chart | SalesChannel, Total Sales |
| Filters (5) | Slicers | Region, Month, SalesChannel, Category, ProductName |

**Design:** a custom dark-blue sidebar with the project branding, KPI cards with icons, and a consistent colour palette across all charts.

---

## 🔍 Key Insights

**Overall performance**

| Metric | Value |
|---|---|
| Total Sales | **₹1,663,673,670** (about ₹166.4 crore) |
| Total Transactions | **200,000** |
| Unique Customers | **27,469** |
| Average Order Value | **₹8,318** |

**Findings**

1. **Regions:** West leads with **32.0%** of sales, followed by South (27.1%), North (24.9%) and East (16.0%). East is the smallest region and also has the lowest online share (about 40% versus 52% in West).
2. **Products:** The top 5 products (Laptop, Smartphone, Air Fryer, Smart Watch, Water Purifier) generate about **74%** of revenue. Laptop alone contributes about **41%**.
3. **Categories:** Electronics makes up **67.6%** of sales and is still growing (+15.6% in the last 3 months versus the 3 months before). Beauty (+14.7%) and Home & Kitchen (+7.8%) are also rising.
4. **Falling categories:** Sports (**-23.8%**) and Clothing (**-11.8%**) declined over the same period. Groceries is stable (+3.9%).
5. **Channels:** Online grew from about **38%** of sales in Jul 2024 to about **59%** in Jun 2025 and overtook Offline in Feb 2025. For the full year the split is Offline 51.4% and Online 48.6%.
6. **Seasonality:** Sales peak in **Oct–Nov 2024** (about ₹17.2 crore per month, the festive season), dip in December, and recover to ₹15.2 crore by Jun 2025.
7. **Customers:** **6,186 customers (22.5%)** purchased more than 10 times and generate about **56.5%** of total sales.

---

## 💡 Recommendations

| Business question | Recommendation |
|---|---|
| Valuable customers | Launch a loyalty or rewards programme for the 6,186 repeat customers, who drive more than half of the sales. |
| Product focus | Prioritise stock, bundles and promotions for Electronics (Laptop, Smartphone) and grow Home & Kitchen. |
| Online vs Offline | Increase investment in online (fastest-growing channel) while keeping offline stores strong for the 51% share still sold there. |
| Regional support | Run targeted marketing and online-adoption campaigns in **East**, the lowest-contributing region. |
| Declining categories | Refresh the range and run discounts on Sports and Clothing to stop the decline. |
| Q3 planning | Q3 starts with the lowest-selling months (Jul 2024 was the weakest). Plan pre-festive campaigns in September to capture the Oct–Nov peak. |

---

## ▶️ How to Run

**SQL (MySQL 8.0)**

```bash
mysql --local-infile=1 -u root -p
```

```sql
SOURCE path/to/MySql/Sales_Uplift_Q3_Strategy.sql;
```

To analyse the full 200,000-row dataset, load the CSV into the same table:

```sql
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'path/to/RetailTransactions.csv'
INTO TABLE RetailTransactions
FIELDS TERMINATED BY ','
IGNORE 1 LINES;
```

> If you see *"Loading local data is disabled"*, enable `local_infile` on both the server (`SET GLOBAL local_infile = 1;`) and the client (`--local-infile=1`). You can also use the MySQL Workbench **Table Data Import Wizard**.

**Excel**

1. Open `Excel/Sales_uplift.xlsx`.
2. Use the slicers on the **Dashboard** sheet to filter by Month, Region and Sales Channel.
3. If the pivots look outdated, go to **Data → Refresh All**.

**Power BI**

1. Open `Power BI/Sales_Uplift_Q3_Strategy_Dashboard.pbix` in Power BI Desktop.
2. If Power BI cannot find the data, go to **Transform data → Data source settings** and point it to your local `RetailTransactions.csv`.
3. Use the slicers in the sidebar and at the top to explore the dashboard.

---

## 🙏 Acknowledgements

- **Practical exam brief (Set A):** for the business scenario, the dataset structure and the analysis goals that shaped this project.
- **Mentors and instructors:** for the guidance and training in SQL, Excel and Power BI that made this work possible.
- **Tool communities:** thanks to the MySQL, Microsoft Excel and Power BI communities, whose documentation and forums helped solve technical challenges along the way.
- **Dataset note:** the 200,000-row dataset used here is synthetically generated for learning purposes and does not represent any real company.
- **AI assistance:** parts of the dataset generation, query review and documentation were prepared with the help of an AI assistant (Claude by Anthropic) and then verified by the author.

---

## 👤 Author

**[Gupta Sneha]**

- 🐙 GitHub: [snehagupta47103-stack]
- 📧 Email: snehagupta47103@gmail.com

---

<div align="center">

⭐ If you found this project useful, please consider giving it a star!

</div>
