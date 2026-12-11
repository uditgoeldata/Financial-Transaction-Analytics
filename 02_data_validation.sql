-- Financial Transaction Analytics
-- Analysis 2: Data Quality and Validation Checks
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+
--
-- Purpose:
-- Run these checks after loading the synthetic data.
-- Review the result of each query. A zero invalid-record count is expected
-- for checks explicitly labelled "expected zero".
-- These checks do not modify data.

USE Financial_Transaction_Analytics;


-- 1. Record counts for all five tables
SELECT 'customers' AS table_name, COUNT(*) AS record_count FROM customers
UNION ALL
SELECT 'cards', COUNT(*) FROM cards
UNION ALL
SELECT 'customer_cards', COUNT(*) FROM customer_cards
UNION ALL
SELECT 'merchants', COUNT(*) FROM merchants
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions;


-- 2. Duplicate primary-key check: expected zero rows
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT card_id, COUNT(*) AS duplicate_count
FROM cards
GROUP BY card_id
HAVING COUNT(*) > 1;

SELECT customer_card_id, COUNT(*) AS duplicate_count
FROM customer_cards
GROUP BY customer_card_id
HAVING COUNT(*) > 1;

SELECT merchant_id, COUNT(*) AS duplicate_count
FROM merchants
GROUP BY merchant_id
HAVING COUNT(*) > 1;

SELECT transaction_id, COUNT(*) AS duplicate_count
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;


-- 3. Duplicate customer and card-product combinations: expected zero rows
-- Project simplification: each customer holds a given card product at most once.
SELECT
    customer_id,
    card_id,
    COUNT(*) AS duplicate_count
FROM customer_cards
GROUP BY customer_id, card_id
HAVING COUNT(*) > 1;


-- 4. Missing required values in transactions: expected zero
SELECT
    SUM(transaction_id IS NULL) AS missing_transaction_id,
    SUM(customer_card_id IS NULL) AS missing_customer_card_id,
    SUM(merchant_id IS NULL) AS missing_merchant_id,
    SUM(transaction_date IS NULL) AS missing_transaction_date,
    SUM(transaction_amount IS NULL) AS missing_transaction_amount,
    SUM(transaction_status IS NULL) AS missing_transaction_status,
    SUM(transaction_type IS NULL) AS missing_transaction_type
FROM transactions;


-- 5. Referential-integrity checks: expected zero
SELECT COUNT(*) AS transactions_without_customer_card
FROM transactions AS t
LEFT JOIN customer_cards AS cc
    ON t.customer_card_id = cc.customer_card_id
WHERE cc.customer_card_id IS NULL;

SELECT COUNT(*) AS transactions_without_merchant
FROM transactions AS t
LEFT JOIN merchants AS m
    ON t.merchant_id = m.merchant_id
WHERE m.merchant_id IS NULL;

SELECT COUNT(*) AS customer_cards_without_customer
FROM customer_cards AS cc
LEFT JOIN customers AS c
    ON cc.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS customer_cards_without_card_product
FROM customer_cards AS cc
LEFT JOIN cards AS ca
    ON cc.card_id = ca.card_id
WHERE ca.card_id IS NULL;


-- 6. Transaction status and type values
-- Review the returned categories and counts.
SELECT transaction_status, COUNT(*) AS record_count
FROM transactions
GROUP BY transaction_status
ORDER BY record_count DESC;

SELECT transaction_type, COUNT(*) AS record_count
FROM transactions
GROUP BY transaction_type
ORDER BY record_count DESC;


-- 7. Invalid transaction amount signs: expected zero
-- Purchases should be positive; refunds and reversals should be negative.
SELECT COUNT(*) AS invalid_amount_sign_records
FROM transactions
WHERE (transaction_type = 'Purchase' AND transaction_amount <= 0)
   OR (transaction_type IN ('Refund', 'Reversal') AND transaction_amount >= 0);


-- 8. Invalid fraud combinations: expected zero
-- A confirmation value should only be present when fraud_flag is true.
SELECT COUNT(*) AS invalid_fraud_confirmation_records
FROM transactions
WHERE fraud_confirmed IS NOT NULL
  AND fraud_flag = FALSE;


-- 9. Fraud review status distribution
SELECT
    CASE
        WHEN fraud_flag = FALSE THEN 'Not Flagged'
        WHEN fraud_flag = TRUE AND fraud_confirmed IS NULL THEN 'Flagged - Pending Review'
        WHEN fraud_flag = TRUE AND fraud_confirmed = FALSE THEN 'Flagged - Not Confirmed'
        WHEN fraud_flag = TRUE AND fraud_confirmed = TRUE THEN 'Confirmed Fraud'
    END AS fraud_review_status,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY fraud_review_status
ORDER BY transaction_count DESC;


-- 10. Transactions dated before the related card issue date: expected zero
SELECT COUNT(*) AS transactions_before_card_issue
FROM transactions AS t
INNER JOIN customer_cards AS cc
    ON t.customer_card_id = cc.customer_card_id
WHERE DATE(t.transaction_date) < cc.issue_date;


-- 11. Cards issued before the customer joined: expected zero
SELECT COUNT(*) AS cards_issued_before_customer_joining
FROM customer_cards AS cc
INNER JOIN customers AS c
    ON cc.customer_id = c.customer_id
WHERE cc.issue_date < c.joining_date;


-- 12. Future-dated transactions: expected zero when checked against current date/time
SELECT COUNT(*) AS future_dated_transactions
FROM transactions
WHERE transaction_date > NOW();


-- 13. Transactions with zero amount: expected zero
SELECT COUNT(*) AS zero_amount_transactions
FROM transactions
WHERE transaction_amount = 0;


-- 14. Card status distribution
SELECT card_status, COUNT(*) AS card_count
FROM customer_cards
GROUP BY card_status
ORDER BY card_count DESC;


-- 15. Transaction coverage by merchant: identify merchants with no transactions
SELECT
    m.merchant_id,
    m.merchant_name,
    COUNT(t.transaction_id) AS transaction_count
FROM merchants AS m
LEFT JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
GROUP BY m.merchant_id, m.merchant_name
ORDER BY transaction_count;


-- 16. Transaction coverage by customer: identify customers with no transactions
SELECT
    COUNT(*) AS customers_without_transactions
FROM customers AS c
LEFT JOIN customer_cards AS cc
    ON c.customer_id = cc.customer_id
LEFT JOIN transactions AS t
    ON cc.customer_card_id = t.customer_card_id
WHERE t.transaction_id IS NULL;


-- Note:
-- A check for transactions after card closure is intentionally not treated
-- as a definitive quality rule in this dataset. Closed-card dates were
-- generated simplistically, so interpret that lifecycle check cautiously.
