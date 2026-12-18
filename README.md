# Day 20 – Retail Sales Analysis Mini Project

## Project overview
This beginner-friendly project analyzes retail orders to understand sales and profit by region, category, product, and month. It also includes a basic machine-learning model to estimate profit.

**Dataset note:** `retail_sales.csv` is a synthetic practice dataset generated for this assignment. It is not real company/customer data.

## Files
- `retail_sales.csv` – sample dataset (500 orders)
- `Day_20_Retail_Sales_Analysis.ipynb` – Python notebook for cleaning, EDA, charts, and ML
- `retail_sales_queries.sql` – PostgreSQL table and analysis queries
- `README.md` – project guide

## Tools
Python, Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn, PostgreSQL, Power BI, GitHub.

## How to run the notebook
1. Install Python and Jupyter Notebook, or open Google Colab.
2. Upload both the notebook and `retail_sales.csv` into the same working folder/session.
3. Install missing packages if needed:
   `pip install pandas numpy matplotlib seaborn scikit-learn`
4. Open the notebook and run cells from top to bottom.

## Project workflow
1. Dataset: load the CSV file.
2. Python: use Pandas and NumPy.
3. Cleaning: remove duplicates and fill missing values.
4. EDA: inspect shape, data types, summary statistics, and totals.
5. Visualization: create regional, category, and monthly charts.
6. SQL: create a PostgreSQL table, import the CSV, and run queries from `retail_sales_queries.sql`.
7. Basic ML: train a Random Forest Regressor to estimate profit and evaluate with MAE, RMSE, and R².
8. Power BI: build an interactive dashboard.
9. GitHub: publish the notebook, CSV, SQL, and README.

## Power BI dashboard instructions
1. Open Power BI Desktop → Get Data → Text/CSV → select `retail_sales.csv`.
2. Select **Transform Data**. Set `order_date` to Date, numeric columns to Decimal Number/Whole Number, and replace blank region values with the most frequent region (or use the cleaned data from the notebook).
3. Select **Close & Apply**.
4. Create these measures:
   - Total Sales = `SUM(retail_sales[sales])`
   - Total Profit = `SUM(retail_sales[profit])`
   - Total Orders = `DISTINCTCOUNT(retail_sales[order_id])`
   - Total Quantity = `SUM(retail_sales[quantity])`
   - Profit Margin = `DIVIDE([Total Profit], [Total Sales], 0)`
5. Add KPI cards for Total Sales, Total Profit, Total Orders, and Profit Margin.
6. Add visuals:
   - Line chart: `order_date` by month on X-axis, Total Sales on Y-axis.
   - Bar chart: `region` by Total Sales.
   - Donut chart: `category` by Total Sales.
   - Bar chart: `product` by Total Profit.
7. Add slicers for Date, Region, and Category. Test that they filter all visuals.
8. Save as `Day_20_Retail_Sales_Dashboard.pbix`.

## GitHub upload steps
1. Sign in to GitHub and choose **New repository**.
2. Repository name: `day-20-retail-sales-analysis`.
3. Add the description: `Retail sales analysis using Python, SQL, machine learning and Power BI`.
4. Set visibility to Public if you are comfortable sharing the synthetic dataset and code.
5. Upload the notebook, CSV, SQL, README, and Power BI `.pbix` file.
6. Click **Commit changes** and copy the repository URL for your submission.

## 5-minute presentation script
**Minute 1 – Introduction:** “My project is Retail Sales Analysis. The goal is to understand sales and profit patterns across regions, product categories, and months.”

**Minute 2 – Dataset and cleaning:** “I used a practice dataset containing order date, region, category, product, quantity, price, discount, sales, and profit. In Python, I checked missing values and duplicates, corrected data types, and prepared the data.”

**Minute 3 – EDA and visualization:** “I calculated total sales, total profit, order count, and average order value. I used charts to compare sales by region, profit by category, and monthly sales trends.”

**Minute 4 – SQL and machine learning:** “I used PostgreSQL queries for totals, grouping, monthly trends, and top products. I also trained a Random Forest regression model to estimate profit and evaluated it using MAE, RMSE, and R-squared.”

**Minute 5 – Power BI and conclusion:** “I created an interactive Power BI dashboard with KPI cards, charts, and slicers. This project helped me practice the complete data analytics workflow from raw data to insights and presentation.”

## Important submission checklist
- [ ] Notebook runs from top to bottom
- [ ] SQL file and query outputs are checked in PostgreSQL
- [ ] Power BI dashboard is saved as `.pbix`
- [ ] README is updated with your name and GitHub repository link
- [ ] All project files are uploaded to GitHub
- [ ] Practice the 5-minute presentation
