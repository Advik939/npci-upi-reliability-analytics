-- 1. Overall Ecosystem Health by Month
SELECT
    "Period",
    COUNT(DISTINCT "UPI Remitter Banks") AS active_banks,
    ROUND(SUM("Total Volume (In Mn)"), 2) AS total_volume_mn,
    ROUND(SUM("Total Volume (In Mn)" * "Approved %") / NULLIF(SUM("Total Volume (In Mn)"), 0) * 100, 2) AS weighted_approved_pct,
    ROUND(SUM("Total Volume (In Mn)" * "BD %") / NULLIF(SUM("Total Volume (In Mn)"), 0) * 100, 2) AS weighted_bd_pct,
    ROUND(SUM("Total Volume (In Mn)" * "TD%") / NULLIF(SUM("Total Volume (In Mn)"), 0) * 100, 2) AS weighted_td_pct,
    ROUND(SUM("Total Debit Reversal Count (In Mn)" * "Debit Reversal Success %") / NULLIF(SUM("Total Debit Reversal Count (In Mn)"), 0) * 100, 2) AS weighted_reversal_success_pct
FROM upi_remitter_clean
GROUP BY "Period"
ORDER BY "Period";

-- 2. Top 10 Remitter Banks by Volume & Reliability Scorecard
SELECT
    "UPI Remitter Banks" AS bank_name,
    ROUND(SUM("Total Volume (In Mn)"), 2) AS total_volume_mn,
    ROUND(SUM("Total Volume (In Mn)") * 100.0 / (SELECT SUM("Total Volume (In Mn)") FROM upi_remitter_clean), 2) AS volume_share_pct,
    ROUND(SUM("Total Volume (In Mn)" * "Approved %") / NULLIF(SUM("Total Volume (In Mn)"), 0) * 100, 2) AS weighted_approved_pct,
    ROUND(SUM("Total Volume (In Mn)" * "BD %") / NULLIF(SUM("Total Volume (In Mn)"), 0) * 100, 2) AS weighted_bd_pct,
    ROUND(SUM("Total Volume (In Mn)" * "TD%") / NULLIF(SUM("Total Volume (In Mn)"), 0) * 100, 2) AS weighted_td_pct,
    ROUND(SUM("Total Debit Reversal Count (In Mn)" * "Debit Reversal Success %") / NULLIF(SUM("Total Debit Reversal Count (In Mn)"), 0) * 100, 2) AS weighted_reversal_success_pct
FROM upi_remitter_clean
GROUP BY "UPI Remitter Banks"
ORDER BY total_volume_mn DESC
LIMIT 10;

-- 3. High-Volume Technical Decline (TD %) Risk Watchlist (Banks >= 100 Mn Total Volume)
SELECT
    "UPI Remitter Banks" AS bank_name,
    ROUND(SUM("Total Volume (In Mn)"), 2) AS total_volume_mn,
    ROUND(SUM("Total Volume (In Mn)" * "TD%") / NULLIF(SUM("Total Volume (In Mn)"), 0) * 100, 2) AS weighted_td_pct,
    ROUND(SUM("Total Volume (In Mn)" * "BD %") / NULLIF(SUM("Total Volume (In Mn)"), 0) * 100, 2) AS weighted_bd_pct
FROM upi_remitter_clean
GROUP BY "UPI Remitter Banks"
HAVING SUM("Total Volume (In Mn)") >= 100
ORDER BY weighted_td_pct DESC
LIMIT 10;

-- 4. Debit Reversal Bottlenecks (Lowest Reversal Success Among High-Volume Banks >= 100 Mn)
SELECT
    "UPI Remitter Banks" AS bank_name,
    ROUND(SUM("Total Debit Reversal Count (In Mn)"), 2) AS total_reversals_mn,
    ROUND(SUM("Total Debit Reversal Count (In Mn)" * "Debit Reversal Success %") / NULLIF(SUM("Total Debit Reversal Count (In Mn)"), 0) * 100, 2) AS weighted_reversal_success_pct
FROM upi_remitter_clean
GROUP BY "UPI Remitter Banks"
HAVING SUM("Total Volume (In Mn)") >= 100
ORDER BY weighted_reversal_success_pct ASC
LIMIT 10;