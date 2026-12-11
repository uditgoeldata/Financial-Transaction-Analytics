-- Financial Transaction Analytics
-- Analysis 1: Overall Transaction Performance
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+

USE Financial_Transaction_Analytics;

-- 1. Total number of transaction attempts
SELECT
    COUNT(*) AS total_transaction_attempts
FROM transactions;

-- 2. Transaction count by status
SELECT
    transaction_status,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY transaction_status
ORDER BY transaction_count DESC;

-- 3. Approval, decline and pending rates
-- Rates use all transaction attempts as the denominator.
SELECT
    COUNT(*) AS total_transaction_attempts,
    SUM(CASE WHEN transaction_status = 'Approved' THEN 1 ELSE 0 END) AS approved_transactions,
    SUM(CASE WHEN transaction_status = 'Declined' THEN 1 ELSE 0 END) AS declined_transactions,
    SUM(CASE WHEN transaction_status = 'Pending' THEN 1 ELSE 0 END) AS pending_transactions,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'Approved' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS approval_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'Declined' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS decline_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'Pending' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS pending_rate_pct
FROM transactions;

-- 4. Total value of approved purchases only
-- Excludes declined/pending transactions, refunds and reversals.
SELECT
    ROUND(SUM(transaction_amount), 2) AS approved_purchase_value
FROM transactions
WHERE transaction_status = 'Approved'
  AND transaction_type = 'Purchase';

-- 5. Average amount across all transaction records
-- Includes every status and transaction type; refunds/reversals are negative.
SELECT
    ROUND(AVG(transaction_amount), 2) AS average_amount_all_transactions
FROM transactions;

-- 6. Average amount of approved purchases only
SELECT
    ROUND(AVG(transaction_amount), 2) AS average_approved_purchase_amount
FROM transactions
WHERE transaction_status = 'Approved'
  AND transaction_type = 'Purchase';

-- 7. Transaction count and value by transaction type
SELECT
    transaction_type,
    COUNT(*) AS transaction_count,
    ROUND(SUM(transaction_amount), 2) AS net_transaction_amount
FROM transactions
GROUP BY transaction_type
ORDER BY transaction_count DESC;

-- 8. Transaction count and value by status and type
SELECT
    transaction_status,
    transaction_type,
    COUNT(*) AS transaction_count,
    ROUND(SUM(transaction_amount), 2) AS net_transaction_amount
FROM transactions
GROUP BY transaction_status, transaction_type
ORDER BY transaction_status, transaction_type;
