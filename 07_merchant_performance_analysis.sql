-- Financial Transaction Analytics
-- Analysis 5: Merchant Performance Analysis
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+

USE Financial_Transaction_Analytics;

-- Business Question 1:
-- Which merchant categories generate the highest approved purchase value?
SELECT
    m.merchant_category,
    COUNT(t.transaction_id) AS approved_purchase_count,
    SUM(t.transaction_amount) AS approved_purchase_value
FROM merchants AS m
INNER JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
WHERE t.transaction_status = 'Approved'
  AND t.transaction_type = 'Purchase'
GROUP BY m.merchant_category
ORDER BY approved_purchase_value DESC;


-- Business Question 2:
-- Which are the top 10 merchants by approved purchase value?
SELECT
    m.merchant_id,
    m.merchant_name,
    m.merchant_category,
    COUNT(t.transaction_id) AS approved_purchase_count,
    SUM(t.transaction_amount) AS approved_purchase_value
FROM merchants AS m
INNER JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
WHERE t.transaction_status = 'Approved'
  AND t.transaction_type = 'Purchase'
GROUP BY
    m.merchant_id,
    m.merchant_name,
    m.merchant_category
ORDER BY approved_purchase_value DESC
LIMIT 10;


-- Business Question 3:
-- What is the average approved purchase amount for each merchant category?
SELECT
    m.merchant_category,
    COUNT(t.transaction_id) AS approved_purchase_count,
    ROUND(AVG(t.transaction_amount), 2) AS average_approved_purchase_amount
FROM merchants AS m
INNER JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
WHERE t.transaction_status = 'Approved'
  AND t.transaction_type = 'Purchase'
GROUP BY m.merchant_category
ORDER BY average_approved_purchase_amount DESC;


-- Business Question 4:
-- What is the transaction status distribution across merchant categories?
SELECT
    m.merchant_category,
    t.transaction_status,
    COUNT(t.transaction_id) AS transaction_count
FROM merchants AS m
INNER JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
GROUP BY
    m.merchant_category,
    t.transaction_status
ORDER BY
    m.merchant_category,
    transaction_count DESC;


-- Business Question 5:
-- Which merchants receive the highest number of transaction attempts?
SELECT
    m.merchant_id,
    m.merchant_name,
    m.merchant_category,
    COUNT(t.transaction_id) AS total_transaction_attempts
FROM merchants AS m
INNER JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
GROUP BY
    m.merchant_id,
    m.merchant_name,
    m.merchant_category
ORDER BY total_transaction_attempts DESC
LIMIT 10;
