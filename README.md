# TechTrend Distributors — SQL Sales Analysis Project

###  Complete SQL-Based Data Analytics Project

This repository contains a **SQL-only data analytics project** designed to analyze sales and business performance for *TechTrend Distributors*. It focuses purely on **SQL query design**, **database analysis**, and **business insights** generation — no Python or Power BI is required.

This project demonstrates your skills in **writing optimized SQL queries**, **using analytical functions**, and **extracting actionable insights** from structured data — ideal for showcasing SQL expertise to recruiters.

---

##  Project Objective

To perform **data-driven analysis** of company sales and identify opportunities to increase overall revenue. The project answers key business questions such as:

* Which region has the highest and lowest total sales?
* Who are the top-performing salespersons?
* Which products and categories contribute most to revenue?
* What is the relationship between discounts and total sales?
* How do monthly and yearly sales trends compare?

---

##  Project Structure

```
TechTrend-Distributors-SQL-Analysis/
├── README.md
├── LICENSE
├── data/
│   └── sample_sales.csv (optional sample data)
├── sql/
│   ├── create_tables.sql
│   ├── seed_data.sql
│   └── queries/
│       ├── region_wise_sales.sql
│       ├── product_ranking.sql
│       ├── top_category.sql
│       ├── discount_vs_sales.sql
│       ├── monthly_performance.sql
│       ├── top_salesperson.sql
│       ├── inventory_status.sql
│       └── marketing_roi.sql
└── docs/
    └── Proposed_Increase_in_Sales.pdf
```

---

## Tools & Technologies Used

| Category           | Tools                                                   |
| ------------------ | ------------------------------------------------------- |
| **Database**       | MySQL                                                   |
| **Query Language** | SQL                                                     |
| **Concepts Used**  | Joins, CTEs, Window Functions, Aggregations, Subqueries |
| **Environment**    | MySQL Workbench / VS Code SQL Extension                 |

---

##  How to Run the Project

### Step 1️⃣ — Create Database and Tables

Run the following script in MySQL:

```sql
SOURCE sql/create_tables.sql;
```

### Step 2️⃣ — Insert or Import Data

If you have CSV data, load it manually or use:

```sql
SOURCE sql/seed_data.sql;
```

### Step 3️⃣ — Execute SQL Queries

Run each query file under the `sql/queries/` folder to generate insights:

```sql
SOURCE sql/queries/region_wise_sales.sql;
SOURCE sql/queries/top_category.sql;
SOURCE sql/queries/product_ranking.sql;
SOURCE sql/queries/discount_vs_sales.sql;
SOURCE sql/queries/monthly_performance.sql;
```

Each query produces a summarized table showing KPIs like total sales, ranking, and performance insights.

---

## 📈 SQL Query Highlights

### 1️⃣ Region Wise Total Sales

Uses **CTE** and **DENSE_RANK()** to rank regions by sales volume.

```sql
WITH Region_Wise_Sales AS (
  SELECT Region, ROUND(SUM(Total_Sales),1) AS Total_Sales
  FROM sales_data
  GROUP BY Region
)
SELECT Region, Total_Sales,
DENSE_RANK() OVER (ORDER BY Total_Sales DESC) AS Ranking
FROM Region_Wise_Sales;
```

### 2️⃣ Top Product Category by Revenue

```sql
SELECT Category, ROUND(SUM(Total_Sales),2) AS Total_Revenue
FROM sales_data
GROUP BY Category
ORDER BY Total_Revenue DESC;
```

### 3️⃣ Best Performing Salesperson

```sql
SELECT SalesPerson, SUM(Total_Sales) AS Total_Sales
FROM sales_data
GROUP BY SalesPerson
ORDER BY Total_Sales DESC
LIMIT 5;
```

### 4️⃣ Discount Impact on Sales

```sql
SELECT Discount_Percentage, ROUND(SUM(Total_Sales),1) AS Total_Sales
FROM sales_data
GROUP BY Discount_Percentage
ORDER BY Discount_Percentage;
```

### 5️⃣ Monthly Performance

```sql
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
       ROUND(SUM(Total_Sales),2) AS Monthly_Sales
FROM sales_data
GROUP BY Month
ORDER BY Month;
```

---

##  Key Business Insights

* **North region** leads in total sales volume and consistency.
* **Electronics** and **Home Appliances** contribute the most revenue.
* **High discounts** don’t always yield higher sales — best range is between 10–15%.
* **Top 5 salespersons** drive 40% of total company revenue.
* **Seasonal peaks** occur in festive months like October–December.

---

## 💡 Recommendations

* Focus inventory restocking on top-selling regions.
* Reallocate sales efforts to underperforming zones.
* Reduce discount percentages on products with stable demand.
* Introduce incentives for mid-tier salespersons to balance performance.

---

## 🧠 Skills Demonstrated

* Writing **optimized SQL queries** using aggregation and ranking.
* Using **Common Table Expressions (CTEs)** and **Window Functions** for advanced insights.
* Applying **real-world business logic** to structured data.
* Presenting findings in a clean, organized, and business-focused way.

---

## 👨‍💻 Author

**Gyanendra Maurya**
📧 [gkmaurya2306@gmail.com](mailto:gkmaurya2306@gmail.com)
🔗 [LinkedIn Profile](https://www.linkedin.com/in/gyanendra-maurya-494205348)

---

## 📄 License

This project is licensed under the **MIT License** — free for educational or professional use.

---

## 🌟 Showcase Tip

> Post on LinkedIn with a short caption:
> “Completed a full SQL-based Sales Analysis project — used complex SQL queries (CTEs, Ranking, Aggregations) to generate insights on region, product, and discount performance.”
>
> Hashtags:
> `#SQL #DataAnalytics #BusinessInsights #MySQL #PortfolioProject`

