-- Financial Transaction Analytics
-- Analysis 6: Fraud Analysis
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+

USE Financial_Transaction_Analytics;

-- Business Question 1:
-- How many transactions were flagged for potential fraud, and how many were confirmed?
SELECT
    COUNT(*) AS total_transaction_attempts,
    SUM(CASE WHEN fraud_flag = TRUE THEN 1 ELSE 0 END) AS flagged_transactions,
    SUM(CASE WHEN fraud_confirmed = TRUE THEN 1 ELSE 0 END) AS confirmed_fraud_transactions,
    SUM(CASE WHEN fraud_confirmed = FALSE THEN 1 ELSE 0 END) AS flagged_but_not_confirmed_transactions,
    SUM(CASE WHEN fraud_flag = TRUE AND fraud_confirmed IS NULL THEN 1 ELSE 0 END) AS pending_fraud_reviews
FROM transactions;


-- Business Question 2:
-- What percentage of all transactions were flagged and what percentage were confirmed fraud?
SELECT
    COUNT(*) AS total_transaction_attempts,
    ROUND(
        100.0 * SUM(CASE WHEN fraud_flag = TRUE THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS flagged_transaction_rate_pct,
    ROUND(
        100.0 * SUM(CASE WHEN fraud_confirmed = TRUE THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS confirmed_fraud_rate_pct
FROM transactions;


-- Business Question 3:
-- How are flagged and confirmed fraud transactions distributed by merchant category?
SELECT
    m.merchant_category,
    COUNT(t.transaction_id) AS total_transaction_attempts,
    SUM(CASE WHEN t.fraud_flag = TRUE THEN 1 ELSE 0 END) AS flagged_transactions,
    SUM(CASE WHEN t.fraud_confirmed = TRUE THEN 1 ELSE 0 END) AS confirmed_fraud_transactions
FROM merchants AS m
INNER JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
GROUP BY m.merchant_category
ORDER BY confirmed_fraud_transactions DESC;


-- Business Question 4:
-- How do flagged and confirmed fraud transactions change month by month?
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transaction_attempts,
    SUM(CASE WHEN fraud_flag = TRUE THEN 1 ELSE 0 END) AS flagged_transactions,
    SUM(CASE WHEN fraud_confirmed = TRUE THEN 1 ELSE 0 END) AS confirmed_fraud_transactions,
    ROUND(
        100.0 * SUM(CASE WHEN fraud_confirmed = TRUE THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS confirmed_fraud_rate_pct
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;


-- Business Question 5:
-- What is the transaction value associated with flagged and confirmed fraud records?
-- This is the recorded transaction amount, not an estimate of financial loss.
SELECT
    CASE
        WHEN fraud_confirmed = TRUE THEN 'Confirmed Fraud'
        WHEN fraud_flag = TRUE AND fraud_confirmed = FALSE THEN 'Flagged - Not Confirmed'
        WHEN fraud_flag = TRUE AND fraud_confirmed IS NULL THEN 'Pending Review'
        ELSE 'Not Flagged'
    END AS fraud_review_status,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS recorded_transaction_amount
FROM transactions
GROUP BY fraud_review_status
ORDER BY transaction_count DESC;
