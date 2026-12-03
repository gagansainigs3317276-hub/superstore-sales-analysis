# Superstore Sales Analysis (SQL + Excel)

Which parts of a US retail business make money, and which lose it? I analysed 9,994 order lines (2014 to 2017) in two parts: ten business questions in SQL, then a deeper look at discounting with more SQL and an Excel dashboard (PivotTables and a DAX measure).

**Headline finding:** rows discounted more than 20% lost **$135,376**, while all other rows earned **$421,773**.

![Profit by discount level](images/01_profit_by_discount.png)

## Dataset

- Sample Superstore: 9,994 rows, 19 columns (order, customer, location, category, sales, quantity, discount, profit).
- No missing values or duplicate rows.
- Data preparation: the order and ship dates arrived as text in mixed formats (`MM-DD-YYYY` and `M/D/YYYY`). I converted them to ISO format (`YYYY-MM-DD`) so that date filters and `STRFTIME` work correctly.
- Totals: sales $2,297,201, profit $286,397, overall margin 12.47%.

## Part 1: ten business questions (SQL)

I started with ten questions on sales, profit, discounts, customers and geography (`01_ten_business_questions.sql`):

1. Total sales, profit and overall margin
2. Sales, profit and margin by category
3. Loss-making sub-categories
4. Region with the lowest margin
5. Top 10 customers by sales, with order counts
6. Monthly sales and profit in 2017
7. Average profit by discount band
8. Average order value by customer segment
9. Five states with the highest and lowest profit
10. Customers with more than five distinct orders

Results:

| Question | Result |
|---|---|
| Totals | Sales $2,297,200.86; profit $286,397.02; margin 12.47% |
| Category margins | Technology 17.40%, Office Supplies 17.04%, Furniture 2.49% |
| Lowest-margin region | Central (7.92%); South 11.93%, East 13.48%, West 14.94% |
| Highest average order value | Home Office ($472.67), ahead of Corporate ($466.41) and Consumer ($449.11) |
| Repeat customers | 464 of 793 customers placed more than five distinct orders |
| Highest-sales month in 2017 | November ($118,448) |

Method notes: margin is aggregate profit divided by aggregate sales, and orders are counted with `COUNT(DISTINCT Order_ID)` because one order can contain several product rows. My attempts and corrections are in `Query_Learning_Notes.md`.

## Part 2: discount deep-dive (SQL + Excel)

Part 1 showed that Furniture's margin is 2.49% and that discounts matter, so Part 2 digs into why.

## Key findings

**1. Discounts above 20% lose money.**
1,393 rows (14% of all rows) were discounted above 20%. They produced $362,770 of sales but a loss of $135,376 (margin -37.32%). The other 8,601 rows earned $421,773 (margin 21.80%). The largest losses in the heavily discounted rows were in Binders (-$38,510), Tables (-$30,698) and Machines (-$29,555).

**2. Furniture earns 32.3% of sales but only 6.4% of profit.**
Furniture earns a 2.49% margin ($18,451 profit on $741,999.80 sales), but the weakness comes from discounting, not the category itself. Rows discounted above 20% lost $54,478 on $195,151 of sales (margin -27.92%), while the remaining rows earned $72,929 at a 13.34% margin, close to the company-wide 12.47%.

**3. Binders look healthy overall but depend on low discounts.**
Binders earn a 14.86% margin overall ($30,222 profit on $203,413 sales). The 910 rows discounted 20% or less earned $68,732 (41.09% margin), while the 613 rows discounted above 20% lost $38,510 (margin -106.56%).

**4. Ten of the 49 states lose money.**
Their combined loss is $98,247, which cuts the profit earned by the other 39 states ($384,644) by about 26%, to $286,397. Four states (Texas, Ohio, Pennsylvania and Illinois) account for $70,869 of that loss (72%), and Texas alone lost $25,729.

![States that lose money](images/03_losing_states.png)

**5. In 2017, six months had a margin below the year's 12.74%.**
The months were February (7.95%), April (2.56%), September (12.51%), October (11.93%), November (8.18%) and December (10.12%). The busiest month, November, earned only 8.18% on $118,448 of sales. In November, 20% of sales were discounted above 20%, and those rows lost $10,778, the largest such loss of any month that year.

![2017 monthly margin](images/04_monthly_margin_2017.png)

Only three of the 17 sub-categories lose money overall: Tables (-$17,725), Bookcases (-$3,473) and Supplies (-$1,189).

![Profit by sub-category](images/02_profit_by_subcategory.png)

## Recommendation

Review the discount policy. Capping discounts at 20% could recover much of the $135k loss if sales volume holds, which should be tested in a pricing review, for example on Binders, Tables and Machines first.

## Limits of this analysis

- The findings show association, not proof of cause. Heavily discounted rows may also differ in product mix or customer type.
- The $135k is what those rows lost. It is not what the company would gain from a cap, because sales volume may fall when discounts are lower.
- Findings 1 to 5 overlap (the same discounted rows appear in several of them), so their dollar amounts should not be added together.
- The Superstore data is a sample dataset, not a real company's records.

## Tools and skills shown

- **SQL (SQLite):** aggregation, `COUNT(DISTINCT)`, `GROUP BY`/`HAVING`, `CASE`, scalar subqueries, subqueries in `FROM`, date functions (`STRFTIME`), share-of-total calculations.
- **Excel:** Excel Table, helper columns (`IF`, `YEAR`, `TEXT`), PivotTables on the Data Model, a DAX measure (`DIVIDE(SUM(Profit), SUM(Sales))`), PivotCharts.
- Checks: every Excel total was tied back to the SQL result (sales $2,297,200.86; profit $286,397.02; 9,994 rows).

## Repository contents

| File | What it is |
|---|---|
| `01_ten_business_questions.sql` | Part 1: the ten business questions |
| `02_discount_analysis.sql` | Part 2: the queries behind the key findings |
| `Query_Learning_Notes.md` | My attempts and corrections while writing the Part 1 queries |
| `Superstore_Dashboard.xlsx` | Excel workbook with the PivotTables and charts. If Excel asks to update links, choose Don't Update. |
| `Superstore_Data.xlsx` | Cleaned data with the helper columns (Excel Table) |
| `Superstore_Query_Results.xlsx` | The output of every query, one sheet per query |
| `Superstore_Project_Report.pdf` | Short written report |
| `Superstore_Analysis.pptx` | Slide deck summarising the findings |
| `superstore.db` | The SQLite database the queries run against |
| `images/` | Chart screenshots used in this README |

## How to reproduce

1. Open `superstore.db` in SQLite (or DB Browser for SQLite), or open `Superstore_Dashboard.xlsx` for the pivots.
2. Run the queries in `01_ten_business_questions.sql` and `02_discount_analysis.sql`.
3. Compare the results with the figures above.

*Author: Gagan Saini*
