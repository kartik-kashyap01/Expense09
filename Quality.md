# Quality checks

- PASS | 39 unique entries
- PASS | 3 refunds worth INR 900
- PASS | Unmapped payment retained
- PASS | February close and March opening
- PASS | Only March and May over budget
- PASS | June exactly at limit

Audit.csv compares the original rows, cleaned ledger and six fixed control totals. All six differences are zero. Verify the June UPI payment before assigning a category. These tests cover Python only. Run Oracle and Power BI separately.
