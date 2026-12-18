# 📊 Multinational Retail Sales & Profit Analysis (MySQL & Power BI)

## 📌 Project Overview
A multinational retail company operating across six countries (US, UK, China, Canada, Nigeria, etc.) faced challenges with fragmented regional sales reports, making it difficult for executives to track real-time performance. 

In this end-to-end data analytics project, I built a data cleaning and integration pipeline by importing raw CSV datasets directly into **MySQL**, followed by an interactive executive dashboard in **Power BI** to uncover regional profitability, sales trends, and pricing strategy insights.

🔗 **[View Full Interactive Showcase & Video Demo on Notion]([https://app.notion.com/p/Port-43a28c2aaca58045bacbc2c40c53a48a?source=copy_link])**

---

## 🛠️ Tech Stack & Tools
* **Database & Data Cleaning:** MySQL (MySQL Workbench)
* **Data Visualization & Modeling:** Power BI Desktop (Power Query, DAX)
* **Version Control:** GitHub

---

## 🔄 Data Workflow & SQL Implementation
The complete SQL script is available in [`sales_analysis.sql`](./retail_sales_cleaning_and_analysis.sql). Key steps include:
1. **Data Ingestion & Integration:** Imported 6 separate country-level raw CSV datasets directly into MySQL and consolidated them into a unified master table (`sales_data`) using `UNION ALL`.
2. **Data Cleaning & Validation:** 
   * Checked for missing (`NULL`) values across critical columns and imputed missing quantities and unit prices using business rules and column averages (`AVG()`).
   * Verified data integrity and ensured zero duplicate records using the primary key (`transaction_id`) with `GROUP BY` and `HAVING COUNT(*) > 1`.
3. **Feature Engineering:** Added calculated columns for `total_amount` (accounting for discounts) and `profit` using `ALTER TABLE` and `UPDATE`.
4. **Exploratory Business Queries:** Wrote analytical queries to identify weekly revenue by country, top 5 best-selling products, top-performing sales representatives, and store-level profitability.

---

## 📈 Power BI Dashboard & DAX Measures
To enable dynamic filtering for executives, I connected the cleaned MySQL database to Power BI and created custom **DAX Measures**:
* `Total Sales` = `SUM(sales_data[total_amount])`
* `Total Profit` = `SUM(sales_data[profit])`
* `Total Orders` = `DISTINCTCOUNT(sales_data[transaction_id])`
* `Average Order Value (AOV)` = `DIVIDE([Total Sales], [Total Orders], 0)`
* `Total Discount Given` = `SUM(sales_data[discount_applied])`

### Dashboard Preview
![Power BI Sales Dashboard]([<img width="1601" height="1077" alt="螢幕擷取畫面 (916)" src="https://github.com/user-attachments/assets/a96c87b4-a189-4716-ab8b-4e0d273263c3" />

])

📥 **[Download the Power BI Report (.pbix)](./multinational_retail_sales_dashboard.pbix)** *(Requires Power BI Desktop to view data model and DAX formulas)*

---

## 💡 Key Business Insights & Recommendations
1. **Discount vs. Profitability Paradox:** Comparing store-level profit and discount rankings revealed that **New York ($66.2K profit)** achieved the highest profitability with moderate discounting (**$4.57K**), and **Toronto ($57.1K profit)** performed nearly as well with even lower discounts (**$4.47K**). Conversely, **Guangzhou ($4.75K discount)** and **London ($4.73K discount)** ranked 2nd and 3rd in total discounts given, yet generated significantly lower profits (**~$52.4K** each), proving that aggressive discounting does not guarantee higher net profit.
2. **Seasonal & Weekly Sales Peaks:** 
   * **Monthly Trend:** Revenue peaked in **December ($0.52M)**, followed by **January ($0.44M)** and **July ($0.43M)**, indicating strong year-end and mid-year holiday demand.
   * **Daily Trend:** **Sunday ($0.77M)** and **Monday ($0.75M)** generated the highest total daily revenue, whereas **Friday ($0.31M)** and **Tuesday ($0.29M)** experienced a sharp drop (~60%–62% lower than Sunday).
3. **Actionable Recommendations:** 
   * Re-evaluate heavy discounting strategies in high-discount, lower-margin cities like **Guangzhou and London**, and benchmark pricing and product-mix strategies against **New York and Toronto**.
   * Launch targeted promotional campaigns on **Tuesdays and Fridays** to boost off-peak traffic, while increasing inventory and staffing ahead of **Sunday/Monday** rushes and the **Q4 holiday peak**.





