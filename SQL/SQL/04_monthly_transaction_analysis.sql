-- Financial Transaction Analytics
-- Analysis 2: Monthly Transaction Performance
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+

USE Financial_Transaction_Analytics;

-- Business Question 1:
-- How does overall transaction activity change month by month?
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transaction_attempts,
    SUM(CASE WHEN transaction_status = 'Approved' THEN 1 ELSE 0 END) AS approved_transactions,
    SUM(CASE WHEN transaction_status = 'Declined' THEN 1 ELSE 0 END) AS declined_transactions,
    SUM(CASE WHEN transaction_status = 'Pending' THEN 1 ELSE 0 END) AS pending_transactions,
    SUM(
        CASE
            WHEN transaction_status = 'Approved'
             AND transaction_type = 'Purchase'
            THEN transaction_amount
            ELSE 0
        END
    ) AS approved_purchase_value,
    ROUND(AVG(transaction_amount), 2) AS average_transaction_amount
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;


-- Business Question 2:
-- What are the monthly approval, decline and pending rates?
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transaction_attempts,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'Approved' THEN 1 ELSE 0 END) / COUNT(*), 2) AS approval_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'Declined' THEN 1 ELSE 0 END) / COUNT(*), 2) AS decline_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'Pending' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pending_rate_pct
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;


-- Business Question 3:
-- How do purchase, refund and reversal volumes and values change month by month?
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS net_transaction_amount
FROM transactions
GROUP BY
    DATE_FORMAT(transaction_date, '%Y-%m'),
    transaction_type
ORDER BY
    transaction_month,
    transaction_type;


-- Business Question 4:
-- What is the monthly average value of approved purchases?
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS approved_purchase_count,
    ROUND(AVG(transaction_amount), 2) AS average_approved_purchase_amount,
    SUM(transaction_amount) AS total_approved_purchase_value
FROM transactions
WHERE transaction_status = 'Approved'
  AND transaction_type = 'Purchase'
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;
