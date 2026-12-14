# NPCI UPI Bank Reliability & Payment Decline Monitor

An end-to-end data analytics project evaluating UPI transaction reliability, Technical Declines (TD), Business Declines (BD), and debit-reversal SLA compliance across 50+ Indian banks using official monthly NPCI UPI datasets.

---

## Executive Findings & Key Metrics
- **Volume-Weighted Ecosystem Approval Rate:** `89.08%` across `156.74K` Mn (`156,737.82` Mn) total transaction volume (`2026_05` to `2026_10`), calculated using volume-weighted aggregations rather than unweighted row averages.
- **Business vs. Technical Declines:** Business Declines (`BD`) account for `10.61%` (customer-side friction such as insufficient funds, wrong PIN, or daily limits), whereas Technical Declines (`TD`) stand at `0.31%` (bank/switch-side infrastructure failures).
- **Debit-Reversal SLA Compliance:** Overall reversal success stands at `89.28%`, with top-performing banks such as HDFC Bank and Axis Bank achieving `98%+` compliance.

---

## Power BI Dashboard Architecture (`dashboard/upi_reliability_monitor.pbix`)
- **Page 1 — NPCI UPI Remitter Bank Reliability & Decline Monitor:** Tracks `156.74K` Mn total volume, `89.08%` weighted approval rate, `10.61%` weighted BD, `0.31%` weighted TD, `89.28%` weighted reversal success, monthly volume/TD trends (`2026_05` to `2026_10`), and bank-wise breakdown.
- **Page 2 — NPCI UPI Decline & Debit Reversal Deep Dive:** Compares remitter banks across Weighted BD %, Weighted TD %, and a bubble/scatter view of Total Volume vs. Weighted Reversal Success %.

---

## Dashboard Preview
### 1. Executive Overview & Remitter Bank Table
![Executive Overview](dashboard/01_ecosystem_overview.png)

### 2. Extended Bank Breakdown & Monthly Trend
![Extended Bank Breakdown](dashboard/02_bank_rankings_table.png)

### 3. Decline & Debit Reversal Deep Dive
![Decline and Reversal Deep Dive](dashboard/03_decline_reversal_deep_dive.png)

---

## Data Cleaning & Analytical Methodology
- **Data Standardization (Power Query):** Consolidated six monthly NPCI UPI Excel reports (`2026_05` to `2026_10`), standardized bank naming conventions across entities, formatted volume and percentage fields, and exported clean datasets to `data/cleaned/`.
- **Relational Validation (SQLite & SQL):** Loaded cleaned tables into `sql/npci_upi.db` and authored SQL queries in `sql/` using volume-weighted aggregations (`SUM(approved_volume) / SUM(total_volume)`) so low-volume banks do not distort ecosystem metrics.
- **BI Modeling & DAX:** Built custom DAX measures in `dashboard/upi_reliability_monitor.pbix` for Volume-Weighted Approval Rate, TD %, BD %, and Debit-Reversal SLA Compliance.

---

## Key Business Recommendations
1. **Prioritize Business Decline Reduction (`10.61%` BD vs `0.31%` TD):** Customer-side friction accounts for over 97% of declines—banks and UPI apps should focus on pre-transaction balance checks, clearer daily-limit alerts, and smoother PIN-retry flows.
2. **Enforce Debit-Reversal SLA Guardrails:** Banks trailing the `89.28%` ecosystem reversal average should benchmark automated reconciliation workflows against top performers (`98%+` compliance) to reduce customer disputes.
3. **Volume-Weighted Risk Monitoring:** Track Tier-1 remitter banks using volume-weighted KPIs so infrastructure spikes at high-traffic banks are caught early.

---

## Tech Stack
- **Data Cleaning & Transformation:** Microsoft Excel / Power Query (`data/raw` -> `data/cleaned`)
- **Relational Storage & Analysis:** SQLite (`DB Browser for SQLite`) & SQL (`sql/`)
- **Visualization & Modeling:** Power BI Desktop & DAX (`dashboard/`)

---

## Repository Structure
```text
npci-upi-reliability-analytics/
├── .gitignore
├── requirements.txt
├── README.md
├── data/
│   ├── raw/
│   └── cleaned/
├── sql/
└── dashboard/
    ├── upi_reliability_monitor.pbix
    ├── 01_ecosystem_overview.png
    ├── 02_bank_rankings_table.png
    └── 03_decline_reversal_deep_dive.pngries
