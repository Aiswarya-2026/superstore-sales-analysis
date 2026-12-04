# superstore-sales-analysis
An end-to-end data analysis project that finds where a retail business makes and loses money. It uses Python (pandas) for cleaning and exploration, MySQL for analysis queries, and Power BI for an interactive dashboard.

Business Problem

The Superstore business sells furniture, office supplies and technology across four US regions. It earns 2.3M in sales but keeps only a 12.47% margin. This project answers:

Which categories and regions make the most profit?
Which products lose money?
Do discounts hurt profit?
When do sales peak?
Are the biggest customers actually profitable?
Dataset
Source: Superstore Dataset (Tableau sample data, available on Kaggle)
Size: 9,994 rows, 21 columns, orders from 2014 to 2017
Key fields: Order Date, Ship Date, Category, Sub-Category, Region, Customer Name, Sales, Quantity, Discount, Profit
Tools Used
Tool	Used for
Python (pandas, matplotlib, seaborn)	Data cleaning and exploratory analysis
MySQL Workbench	Business questions answered with SQL
Power BI Desktop	Interactive dashboard
GitHub	Version control and portfolio
Process
Cleaned the data in pandas: converted date columns, checked for missing values and duplicates, and created Year, Month and Profit Margin fields.
Loaded it into MySQL and wrote queries with GROUP BY, CASE WHEN, HAVING, and date functions.
Built a Power BI dashboard with KPI cards, a monthly trend, discount analysis, sub-category profit, regional performance, a top-customers table, and slicers for Region, Category and Year.
Key Findings

Overall: 2.30M in sales, 286.4K in profit, 12.47% margin.

Technology is the most profitable category. It earns 145.5K at a 17.4% margin. Office Supplies is close behind (122.5K, 17.04%). Furniture earns only 18.5K, a 2.49% margin, despite sales similar to Office Supplies.
Three sub-categories lose money: Tables (-17.7K), Bookcases (-3.5K) and Supplies (-1.2K). Tables and Bookcases also carry the highest average discounts in Furniture (26.1% and 21.1%).
Profit turns negative above a 20% discount. Orders with no discount earned about 321K and 1-20% discounts earned about 101K. The 1,393 orders discounted above 20% lost about 135K combined.
Central is the weakest region. It has a 7.92% margin and the highest average discount (24%). West is the strongest with a 14.94% margin and the lowest average discount (10.9%).
Sales are seasonal. November (352K), December (325K) and September (308K) together make up about 43% of annual sales. January and February are the weakest months.
The top customer is not the most valuable. Sean Miller ranks first by sales (25.0K) but has a net loss of about 2.0K, while Tamara Chand earns 9.0K profit on 19.1K in sales.
Recommendations
Cap discounts at about 20%, starting with Tables, Bookcases and the Central region.
Review Furniture pricing and costs, since its margin is far below the other categories.
Plan inventory and marketing around the September to December peak.
Track customer profit, not just sales, when deciding which accounts get discounts.
Limitations
Discounts and losses move together in this data, but this analysis does not prove discounting is the only cause. Product costs and pricing may also play a part.
The data covers 2014 to 2017 only, so findings may not reflect current trends.

Challenges
The MySQL Workbench Table Data Import Wizard silently dropped 300 of the 9,994 rows. I caught this by comparing COUNT(*) in MySQL with the row count in pandas, then reloaded the data with a generated SQL script and confirmed all 9,994 rows were present.

