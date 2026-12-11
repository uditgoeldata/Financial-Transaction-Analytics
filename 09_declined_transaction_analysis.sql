-- Financial Transaction Analytics
-- Analysis 7: Declined Transaction Analysis
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+

USE Financial_Transaction_Analytics;

-- Business Question 1:
-- What is the decline rate for each card category?
SELECT
    c.card_category,
    COUNT(t.transaction_id) AS total_transaction_attempts,
    SUM(CASE WHEN t.transaction_status = 'Declined' THEN 1 ELSE 0 END) AS declined_transactions,
    ROUND(
        100.0 * SUM(CASE WHEN t.transaction_status = 'Declined' THEN 1 ELSE 0 END)
        / COUNT(t.transaction_id),
        2
    ) AS decline_rate_pct
FROM cards AS c
INNER JOIN customer_cards AS cc
    ON c.card_id = cc.card_id
INNER JOIN transactions AS t
    ON cc.customer_card_id = t.customer_card_id
GROUP BY c.card_category
ORDER BY decline_rate_pct DESC;


-- Business Question 2:
-- Which merchant categories have the highest decline rates?
SELECT
    m.merchant_category,
    COUNT(t.transaction_id) AS total_transaction_attempts,
    SUM(CASE WHEN t.transaction_status = 'Declined' THEN 1 ELSE 0 END) AS declined_transactions,
    ROUND(
        100.0 * SUM(CASE WHEN t.transaction_status = 'Declined' THEN 1 ELSE 0 END)
        / COUNT(t.transaction_id),
        2
    ) AS decline_rate_pct
FROM merchants AS m
INNER JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
GROUP BY m.merchant_category
ORDER BY decline_rate_pct DESC;


-- Business Question 3:
-- How does the number and rate of declined transactions change month by month?
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transaction_attempts,
    SUM(CASE WHEN transaction_status = 'Declined' THEN 1 ELSE 0 END) AS declined_transactions,
    ROUND(
        100.0 * SUM(CASE WHEN transaction_status = 'Declined' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS decline_rate_pct
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;


-- Business Question 4:
-- Which 10 merchants have the highest number of declined transactions?
SELECT
    m.merchant_id,
    m.merchant_name,
    m.merchant_category,
    COUNT(t.transaction_id) AS total_transaction_attempts,
    SUM(CASE WHEN t.transaction_status = 'Declined' THEN 1 ELSE 0 END) AS declined_transactions,
    ROUND(
        100.0 * SUM(CASE WHEN t.transaction_status = 'Declined' THEN 1 ELSE 0 END)
        / COUNT(t.transaction_id),
        2
    ) AS decline_rate_pct
FROM merchants AS m
INNER JOIN transactions AS t
    ON m.merchant_id = t.merchant_id
GROUP BY
    m.merchant_id,
    m.merchant_name,
    m.merchant_category
HAVING SUM(CASE WHEN t.transaction_status = 'Declined' THEN 1 ELSE 0 END) > 0
ORDER BY declined_transactions DESC
LIMIT 10;
