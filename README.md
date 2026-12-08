# NPCI UPI Bank Reliability & Payment Decline Monitor

An end-to-end data analytics project evaluating UPI transaction reliability, Technical Declines (TD), Business Declines (BD), and debit-reversal SLA compliance across 50+ Indian banks using official monthly NPCI UPI datasets.

---

## Executive Findings & Key Metrics (Baseline)
- **Volume-Weighted Ecosystem Approval Rate:** `89.08%` across the analyzed UPI transaction window (computed using volume-weighted aggregations rather than unweighted row averages).
- **Business vs. Technical Declines:** Business Declines (`BD`) account for `10.61%` (customer-side friction such as insufficient funds, wrong PIN, or daily limits), whereas Technical Declines (`TD`) stand at `0.31%` (bank/switch-side infrastructure failures).

---

## Tech Stack & Requirements
- **Data Cleaning & Transformation:** Microsoft Excel / Power Query (`data/raw` → `data/cleaned`)
- **Relational Storage & Analysis:** SQLite (`DB Browser for SQLite`) & SQL (`sql/`)
- **Visualization & Modeling:** Power BI Desktop & DAX (`dashboard/`)

---

## Current Repository Structure
```text
npci-upi-reliability-analytics/
├── .gitignore
├── requirements.txt
├── README.md
└── data/
    ├── raw/       # Official monthly NPCI UPI Excel datasets
    └── cleaned/   # Standardized datasets ready for SQL & Power BI



## Project Development Roadmap & Build Log
​Day 1: Initialized repository with .gitignore, requirements.txt, and project overview in README.md.
​Day 2: Uploaded data/raw and data/cleaned NPCI UPI datasets and documented ecosystem baseline metrics (89.08% approval rate, 10.61% BD, 0.31% TD).
- **Day 3:** Built `sql/npci_upi.db` and `sql/ecosystem_reliability.sql` for volume-weighted ecosystem reliability calculations.

