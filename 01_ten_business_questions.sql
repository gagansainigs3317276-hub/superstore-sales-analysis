--Q1 What are the total sales, total profit, and overall profit margin?

select sum(Sales) as TotalSales,Sum(Profit) As TotalProfit, Round((Sum(profit)/Sum(Sales))*100,2) As TotalMargin
From Superstore;

--Q2 How do sales and profit compare across the three categories?

select Category,Sum(Sales) As TotalSales,Sum(Profit) As TotalProfit,Round((Sum(Profit)/NullIf(Sum(Sales),0))*100,2) As TotalMargin
From Superstore
group By Category
order By Round((Sum(Profit)/NullIf(Sum(Sales),0))*100,2) Desc;

--Q3 Which sub-categories lose money overall?

select Sub_Category,Sum(Sales) As TotalSales,Sum(profit) As TotalProfits
from Superstore
group By Sub_Category
having Sum(profit) < 0
order BY Sum(profit) Asc;

--Q4 Which region has the lowest profit margin?

select Region,Sum(Sales) As TotalSales,
Sum(Profit) As TotalProfit,
Round((Sum(Profit)/nullif(Sum(sales),0))*100,2) As ProfitMargin
From superstore
Group BY region
Order By ProfitMargin
Limit 1;

--Q5 Who are the top 10 customers by total sales, and how many orders did each place?

select Customer_ID,
sum(Sales) As TotalSales,
Count(Distinct Order_ID) As OrderCount
From Superstore
Group By Customer_ID
Order BY TotalSales Desc
Limit 10;

--Q6 What does monthly sales look like for the latest year?

select STRFTIME('%m',Order_Date) As Month,
Sum(Sales) As TotalSales,
Sum(Profit) As TotalProfit,
Round((Sum(Profit)/nullif(Sum(sales),0))*100,2) As ProfitMargin
from Superstore
Where STRFTIME('%Y',Order_Date) = '2017'
Group BY Month;

--Q7 How does discount level affect profit?

Select
Case
When Discount = 0 Then 'No Discount' 
When Discount <= 0.20 Then 'Low Discount'
When Discount >0.20 And Discount<=0.40 Then 'Medium Discount'
Else 'High Discount'
END
As DiscountGroup,
Avg(Profit) As AvgProfit
From Superstore
Group BY DiscountGroup
Order BY AvgProfit Desc;

--Q8 What is the average order value for each customer segment?

select Segment,
count(Distinct Order_ID) As NumberOfOrders,
Round((Sum(sales)*1.0/nullif(count(distinct order_id),0)),2) As AOV
from superstore
group by segment
order by AOV desc;

--Q9 Which 5 states make the most profit, and which 5 lose the most?

select State,sum(Profit) As TotalProfit
from Superstore
group by state
order by TotalProfit Desc
limit 5;

select State,sum(Profit) As TotalProfit
from Superstore
group by state
order by TotalProfit Asc
limit 5;

--Q10 How many customers have placed more than 5 orders (repeat buyers)?

Select count(*) as NumberOfCustomers
from (select Customer_ID,
	Count(distinct Order_ID) As NumberOfOrders
	from superstore
	Group by Customer_ID
	having NumberOfOrders > 5)
as CustomerOrders;

