# Personal Expense Tracker and Budget Dashboard
HCL training programme | ABES Engineering College | Project 9

## Question
Can a student stay within a six-month allowance and still overspend in individual months?

## Method
The sample represents six months of simulated student expenses, recorded in whole rupees.
A row is one payment or refund. The first word of the description determines its category.
Refunds reduce the original category in the posting month. An unknown UPI payment stays in
the ledger so missing information cannot make spending appear lower.

| Month | Net INR | Budget less spend | Status |
|---|---:|---:|---|
| Jan | 8,250 | 750 | OK |
| Feb | 8,900 | 100 | OK |
| Mar | 9,400 | -400 | Breach |
| Apr | 8,000 | 1,000 | OK |
| May | 9,800 | -800 | Breach |
| Jun | 9,000 | 0 | At limit |

## Findings
Payments of INR 54,250 less INR 900 in refunds leave INR 53,350 spent.
The six-month surplus of INR 650 hides two breaches. A monthly alert catches both.
May exceeded April by INR 1,800. Net book purchases explain INR 900 of that increase,
after a refund of INR 400. Travel rose by INR 350, food by INR 300, leisure by INR 200
and utilities by INR 50. Housing stayed constant at INR 4,500.

## Action
Reserve part of April's INR 1,000 surplus for expected book purchases in May.
Keep May's original alert visible so transfers do not conceal overspending.
Check the INR 750 June UPI payment against a receipt before labelling it.

## Limits
The figures illustrate the method. Six synthetic months cannot establish student spending
habits or predict future costs. The pie assumes non-negative net totals per category.
Use a signed bar chart if a later refund makes a category negative.
