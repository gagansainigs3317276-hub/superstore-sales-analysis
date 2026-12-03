-- Superstore sales analysis: key queries (SQLite)
-- Table: superstore (9,994 rows, orders 2014-2017). Dates stored as ISO text (YYYY-MM-DD).

-- 1. Headline: profit by discount band (20% or less vs above 20%)
SELECT CASE WHEN Discount <= 0.20 THEN '20% or less' ELSE 'Above 20%' END AS Discount_Band,
       COUNT(*)                                    AS Row_Count,
       ROUND(SUM(Sales), 2)                        AS Total_Sales,
       ROUND(SUM(Profit), 2)                       AS Total_Profit,
       ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2)  AS Margin_Pct
FROM superstore
GROUP BY Discount_Band;

-- 2. Category share of total sales vs total profit
SELECT Category,
       ROUND(SUM(Sales), 2)  AS Total_Sales,
       ROUND(SUM(Profit), 2) AS Total_Profit,
       ROUND(SUM(Sales)  * 100.0 / (SELECT SUM(Sales)  FROM superstore), 1) AS Sales_Share_Pct,
       ROUND(SUM(Profit) * 100.0 / (SELECT SUM(Profit) FROM superstore), 1) AS Profit_Share_Pct
FROM superstore
GROUP BY Category;

-- 3. Furniture: margin overall and by discount band
SELECT Category,
       ROUND(SUM(Sales), 2)  AS Total_Sales,
       ROUND(SUM(Profit), 2) AS Total_Profit,
       ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS Total_Margin,
       (SELECT ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        FROM superstore WHERE Category = 'Furniture' AND Discount <= 0.20) AS Margin_20_Or_Less,
       (SELECT ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        FROM superstore WHERE Category = 'Furniture' AND Discount >  0.20) AS Margin_Above_20
FROM superstore
WHERE Category = 'Furniture'
GROUP BY Category;

-- 4. Binders: margin overall and by discount band
SELECT Sub_Category,
       ROUND(SUM(Sales), 2)  AS Total_Sales,
       ROUND(SUM(Profit), 2) AS Total_Profit,
       ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS Total_Margin,
       (SELECT ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        FROM superstore WHERE Sub_Category = 'Binders' AND Discount <= 0.20) AS Margin_20_Or_Less,
       (SELECT ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        FROM superstore WHERE Sub_Category = 'Binders' AND Discount >  0.20) AS Margin_Above_20
FROM superstore
WHERE Sub_Category = 'Binders'
GROUP BY Sub_Category;

-- 5. States that lose money (count and combined loss)
SELECT COUNT(*)                     AS Losing_States,
       ROUND(SUM(State_Profit), 2)  AS Combined_Loss
FROM (SELECT State, SUM(Profit) AS State_Profit
      FROM superstore
      GROUP BY State
      HAVING SUM(Profit) < 0);

-- 5b. The losing states, worst first
SELECT State, ROUND(SUM(Profit), 2) AS State_Profit
FROM superstore
GROUP BY State
HAVING SUM(Profit) < 0
ORDER BY State_Profit;

-- 6. 2017 months with a margin below the year's overall margin
SELECT STRFTIME('%m', Order_Date)                       AS Month,
       ROUND(SUM(Sales), 2)                             AS Total_Sales,
       ROUND(SUM(Profit), 2)                            AS Total_Profit,
       ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2)       AS Margin_Pct
FROM superstore
WHERE Order_Date >= '2017-01-01' AND Order_Date < '2018-01-01'
GROUP BY STRFTIME('%m', Order_Date)
HAVING SUM(Profit) * 100.0 / SUM(Sales) <
       (SELECT SUM(Profit) * 100.0 / SUM(Sales)
        FROM superstore
        WHERE Order_Date >= '2017-01-01' AND Order_Date < '2018-01-01')
ORDER BY Margin_Pct;

-- 7. Profit by sub-category, worst first
SELECT Sub_Category, ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Sub_Category
ORDER BY Total_Profit;
