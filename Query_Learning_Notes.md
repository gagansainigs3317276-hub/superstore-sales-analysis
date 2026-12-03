# SQL Learning Notes — Attempts and Corrections

- Q1: Used SUM for sales and profit. Recommended robust margin: `SUM(Profit)*100.0/NULLIF(SUM(Sales),0)`.
- Q2: Used GROUP BY Category and aggregate margin.
- Q3: Corrected aggregate filtering from WHERE to `HAVING SUM(Profit)<0`.
- Q4: Used grouped regional margin, ascending sort, and LIMIT 1.
- Q5: Replaced COUNT(Order_ID) with `COUNT(DISTINCT Order_ID)` to count unique orders, not order line items.
- Q6: Corrected SQLite date formatting: `%m` is month; `%M` is minute. Used STRFTIME and ORDER BY Month.
- Q7: Corrected CASE syntax (THEN, valid conditions, END) and grouped by discount band.
- Q8: Used COUNT(DISTINCT Order_ID) for order count; used aggregate division for AOV.
- Q9: Corrected duplicate FROM typo; used ascending and descending profit rankings.
- Q10: Moved grouped customer query into FROM as a subquery and counted its rows with COUNT(*). Validated result: 464.

## Final Q10 query
```sql
SELECT COUNT(*) AS NumberOfCustomers
FROM (
 SELECT Customer_ID, COUNT(DISTINCT Order_ID) AS NumberOfOrders
 FROM Superstore
 GROUP BY Customer_ID
 HAVING COUNT(DISTINCT Order_ID)>5
) AS CustomerOrders;
```
