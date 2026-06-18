/*
=====================================
E-Commerce Sales Analysis
SQL Analysis Queries
=====================================
*/


--KPI Analysis
select
    SUM(Sales_Amount) as Total_Sales,
    SUM(Profit) as Total_Profit,
    COUNT(Order_ID) as Total_Orders,
    AVG(Discount) * 100 as Average_Discount,
    SUM(Quantity) as Total_Quantity_Sold
from [dbo].[ecommerce_sales_dataset_15000_r$];

-- Sales by State
select State, sum(Sales_Amount) as Total_Sales from [dbo].[ecommerce_sales_dataset_15000_r$]
group by state order by Total_Sales desc;

-- Profit by Product Category
select Product_Category, sum(Profit) as Total_Profit from [dbo].[ecommerce_sales_dataset_15000_r$]
group by Product_Category order by Total_Profit desc;

-- Top 10 Products by Revenue
select TOP 10 Product_Name, sum(Sales_Amount) as Revenue from [dbo].[ecommerce_sales_dataset_15000_r$]
group by Product_Name order by Revenue desc;

-- Most Popular Payment Mode
select Payment_Mode, count(Payment_Mode) as Usage from [dbo].[ecommerce_sales_dataset_15000_r$]
group by Payment_Mode order by Usage desc;

-- Monthly Sales Trend
select datename(Month, Order_Date) as Month, sum(Sales_Amount) as Total_Sales from [dbo].[ecommerce_sales_dataset_15000_r$]
group by datename(Month, Order_Date), Month(Order_Date) order by Month(Order_Date);