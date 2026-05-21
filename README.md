## Mobile Manufacturer Data Analysis — Advanced SQL Case Study
# Project Overview
Analyzed cellphone sales and transaction data for a mobile manufacturer database.Designed complete Star Schema database 
from scratch and wrote 10 advanced SQL queries to extract key business insights across customer purchases,
manufacturer performance and regional sales trends
# Tools Used
MS SQL Server
SQL (Joins, Subqueries, Aggregations, EXCEPT, Date Functions)
Star Schema Database Design
# Dataset
Database Name: Cellphones Information
5 Tables Designed from Scratch:
DIM_DATE — Date, Year, Quarter, Month
DIM_CUSTOMER — Customer ID, Name, Email, Phone
DIM_MODEL — Model ID, Model Name, Unit Price, Manufacturer ID
DIM_MANUFACTURER — Manufacturer ID, Manufacturer Name
DIM_LOCATION — Location ID, ZipCode, Country, State, City
FACT_TRANSACTIONS — Model, Customer, Location, Date, TotalPrice, Quantity
# Relationship diagram
<img width="661" height="361" alt="image" src="https://github.com/user-attachments/assets/934fa0cc-f380-4a5a-b0e4-47f75e621505" />

# Analysis Performed (10 Advanced Queries)
1.Listed all states where customers bought cellphones from 2005 till today
2.Found which state in the US buys the most Samsung cell phones
3.Showed number of transactions for each model per zip code per state
4.Found the cheapest cellphone with its price
5.Calculated average price for each model in top 5 manufacturers by sales quantity ordered by average price
6.Listed customers and average amount spent in 2009 where average spend is higher than 500
7.Found models that were in top 5 by quantity in 2008, 2009 and 2010 simultaneously
8.Found manufacturer with 2nd highest sales in 2009 and manufacturer with 2nd highest sales in 2010
9.Found manufacturers that sold cellphones in 2010 but did not sell in 2009
10.Found top 100 customers with average spend, average quantity by year and percentage change in spend
# Key Insights Found
Identified top states driving cellphone purchases from 2005 onwards
Samsung had a dominant state for purchases in the US market
Found manufacturers consistently in top 5 across 3 consecutive years (2008-2010)
Identified manufacturers who entered market in 2010 but were absent in 2009
Calculated YoY percentage change in spend for top 100 customers
# Skills Demonstrated
Star Schema database design from scratch
Multi-table JOIN operations (5 tables)
Subqueries and nested queries
EXCEPT logic for set operations
Date-based filtering across multiple years
Ranking and Top N analysis
YoY percentage change calculation
Manufacturer and regional performance analysis
# Contact
LinkedIn: linkedin.com/in/manish-k-jha-80795b284
GitHub: github.com/manish05jha04
Email: manish05jha04@gmail.com
