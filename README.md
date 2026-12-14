# Project 09 | Personal expenses
Run python build.py with Python 3.10+ in an empty working folder. No packages are
needed for the standard build. Rebuilding replaces generated files. Keep edits separately.
Open Dashboard.html in a browser. Read Report.md and Quality.md alongside Audit.csv.
Month changes cards and pie. Category narrows the detail table. The trend remains in view.

## Data model
~~~mermaid
erDiagram
    Budgets ||--o{ Expenses : covers
    Budgets {
        date MonthStart PK
        int Budget
    }
    Expenses {
        int ID PK
        date Posted
        string Details
        int INR
        string Category
        date MonthStart FK
    }
~~~
Net spend sums signed payments. Refunds show the magnitude of negative amounts.
Remaining equals budget less net spend. Only a negative remaining amount triggers a breach.
Category share divides category net spend by total net spend for the selected period.

## Oracle
Run oracle.sql once in a fresh schema with SQL Developer F5. Inspect DBMS Output.
Expect March and May breaches, June OK, 39 ledger rows and six monthly rows.
Compare the ordered view with Audit.csv. The procedure raises an error for a missing budget.

## Power BI Desktop
Import Expenses.csv and Budgets.csv as separate tables. Set Posted and both MonthStart
fields to Date and INR and Budget to Whole Number. Create a single-direction relationship
from Budgets[MonthStart] (one) to Expenses[MonthStart] (many). Create each measure separately.

    Net Spend = SUM(Expenses[INR])
    Allowance = SUM(Budgets[Budget])
    Remaining = [Allowance] - [Net Spend]
    Refunds = -COALESCE(CALCULATE([Net Spend], Expenses[INR] < 0), 0)
    Over Months = COUNTROWS(FILTER(VALUES(Budgets[MonthStart]), [Remaining] < 0)) + 0

Use cards for Net Spend, Allowance, Remaining, Refunds and Over Months.
Line chart uses Budgets[MonthStart] as a date (no hierarchy), Net Spend and Allowance.
Pie uses Expenses[Category] and Net Spend. Add MonthStart and Category slicers.
Use Edit interactions so Category only filters the transaction table with Posted,
Details, Category and INR. Keep the trend independent of both slicers.
For drill-down, create a hierarchy of Category then Details in Expenses and use it
on the axis of a bar chart with Net Spend. Enable drill mode and click Education.
Verify totals of 53350, 54000, 650, 900 and 2 with filters cleared. Select May to
check 9800 and -800, then Education to see 1600 and -400 in the table.
Save as Expense09.pbix in the output folder before creating the final submission ZIP.

## Demo
Optional browser recording requires pip install playwright and python -m playwright install chromium.
Run python build.py --video. The recording shows the HTML dashboard, not Power BI.
For a narrated Power BI demo, show the six-month balance, drill into May books,
show June at the limit, then display the Oracle output and the six audit rows.

## Repository
Review all files, add your own details and follow the training programme's disclosure rules.
Create an empty GitHub repository with the required visibility. Inside Expense09 run
git init, git add ., git commit -m "Expense analysis and budget checks", git branch -M main,
git remote add origin YOUR_REPOSITORY_URL and git push -u origin main.
Before uploading, include the PBIX and recording and compress the final folder again.
