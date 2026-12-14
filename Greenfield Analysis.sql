Alter Table greenfields.products
Change column `ï»¿Product_ID` Product_ID Varchar(50);

Alter Table greenfields.customers
Change column `ï»¿Customer_ID` Customer_ID Varchar(50);

Alter Table greenfields.sales
Change column `ï»¿Order_ID` Order_ID Varchar(50);

Alter Table greenfields.operations
change column `ï»¿Order_ID` Order_ID varchar(50);


select*
from greenfields.sales;

select*
from greenfields.customers;

Select*
from greenfields.operations;

select*
from greenfields.products;

--- 1. How much revenue does the business generate?
Select
	sum(Gross_Sales_NGN) AS Total_Gross_Revenue,
    sum(Discount_Amount_NGN) AS Total_Discounts,
    sum(Sales_Amount_NGN) AS Total_Net_Revenue
From greenfields.sales;

--- 2. Which products generate the highest and lowest sales?

select
	p.Product_ID,
	p.Product_Name,
    sum(s.Quantity) AS Total_Units_Sold,
    sum(s.Sales_Amount_NGN) AS Total_Revenue
from greenfields.sales s 
join greenfields.products p ON s.Product_ID = p.Product_ID
group by p.Product_ID, p.Product_Name
order by Total_Revenue DESC;
    
    
--- 3. Which states performed best

select
	c.State,
    count(distinct s.Order_ID) as Total_Orders,
    Sum(s.Quantity) as Total_Units,
    sum(s.Sales_Amount_NGN) as Total_Revenue
from greenfields.sales s 
join greenfields.customers c ON s.Customer_ID = c.Customer_ID
group by c.State
order by Total_Revenue DESC;


--- 4. Which months experienced the highest and lowest
select 
	date_format(Order_Date, '%Y-%m') AS Sales_Month,
    count(distinct Order_ID) as Total_Orders,
    sum(Sales_Amount_NGN) as Monthly_Revenue
from greenfields.sales
group by Sales_Month
order by Monthly_Revenue DESC;

--- 5. Which customers type contribute most to revenue?
select
    c.Customer_Type,
    count(Distinct s.Order_ID) as Total_Orders,
    sum(s.Sales_Amount_NGN) as Total_Revenue
from greenfields.sales s
join greenfields.customers c ON s.Customer_ID = c.Customer_ID
group by c.Customer_Type
order by Total_Revenue DESC
Limit 10;
    
    
--- 6. Which products or locations need management attention?
select
	Dispatch_Warehouse,
    Delivery_Status,
    count(Order_ID) as Order_Count
from greenfields.operations
group by Dispatch_Warehouse, Delivery_Status
Order by Dispatch_Warehouse, Order_Count DESC;

--- 7. What is the company profit and profit margin?
select 
	sum(s.Sales_Amount_NGN) AS Net_Revenue,
    sum(s.Quantity * p.Unit_Cost_NGN) AS Total_Cost,
    sum(s.Sales_Amount_NGN - (s.Quantity * p.Unit_Cost_NGN)) as Total_Profit,
    Round(
		(sum(s.Sales_Amount_NGN - (s.Quantity * p.Unit_Cost_NGN)) / sum(s.Sales_Amount_NGN))*100,
        2
	) as Profit_Margin_Percent
from greenfields.sales s
JOIN greenfields.products p ON s.Product_ID = p.Product_ID;

