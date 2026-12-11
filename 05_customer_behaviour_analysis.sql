-- Financial Transaction Analytics
-- Analysis 3: Customer Behaviour Analysis
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+

USE Financial_Transaction_Analytics;

-- Business Question 1:
-- How many unique customers have made at least one transaction?
SELECT
    COUNT(DISTINCT cc.customer_id) AS transacting_customers
FROM customer_cards AS cc
INNER JOIN transactions AS t
    ON cc.customer_card_id = t.customer_card_id;


-- Business Question 2:
-- Who are the top 10 customers by approved purchase value?
SELECT
    c.customer_id,
    c.customer_name,
    SUM(t.transaction_amount) AS approved_purchase_value,
    COUNT(*) AS approved_purchase_count
FROM customers AS c
INNER JOIN customer_cards AS cc
    ON c.customer_id = cc.customer_id
INNER JOIN transactions AS t
    ON cc.customer_card_id = t.customer_card_id
WHERE t.transaction_status = 'Approved'
  AND t.transaction_type = 'Purchase'
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY approved_purchase_value DESC
LIMIT 10;


-- Business Question 3:
-- What is the average approved purchase value per transacting customer?
-- Customers with no approved purchases are excluded from this average.
SELECT
    ROUND(AVG(customer_purchase_value), 2) AS avg_approved_purchase_value_per_customer
FROM (
    SELECT
        cc.customer_id,
        SUM(t.transaction_amount) AS customer_purchase_value
    FROM customer_cards AS cc
    INNER JOIN transactions AS t
        ON cc.customer_card_id = t.customer_card_id
    WHERE t.transaction_status = 'Approved'
      AND t.transaction_type = 'Purchase'
    GROUP BY cc.customer_id
) AS customer_totals;


-- Business Question 4:
-- How frequently do customers transact?
-- Frequency groups are based on each customer's total transaction attempts.
SELECT
    CASE
        WHEN transaction_count = 1 THEN '1 transaction'
        WHEN transaction_count BETWEEN 2 AND 5 THEN '2-5 transactions'
        WHEN transaction_count BETWEEN 6 AND 10 THEN '6-10 transactions'
        ELSE 'More than 10 transactions'
    END AS transaction_frequency_group,
    COUNT(*) AS customer_count
FROM (
    SELECT
        cc.customer_id,
        COUNT(t.transaction_id) AS transaction_count
    FROM customer_cards AS cc
    INNER JOIN transactions AS t
        ON cc.customer_card_id = t.customer_card_id
    GROUP BY cc.customer_id
) AS customer_activity
GROUP BY transaction_frequency_group
ORDER BY
    CASE transaction_frequency_group
        WHEN '1 transaction' THEN 1
        WHEN '2-5 transactions' THEN 2
        WHEN '6-10 transactions' THEN 3
        ELSE 4
    END;


-- Business Question 5:
-- How many customers have made transactions in each city?
SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS transacting_customers,
    COUNT(t.transaction_id) AS total_transaction_attempts
FROM customers AS c
INNER JOIN customer_cards AS cc
    ON c.customer_id = cc.customer_id
INNER JOIN transactions AS t
    ON cc.customer_card_id = t.customer_card_id
GROUP BY c.city
ORDER BY transacting_customers DESC;
