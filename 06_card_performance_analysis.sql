-- Financial Transaction Analytics
-- Analysis 4: Card Performance Analysis
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+

USE Financial_Transaction_Analytics;

-- Business Question 1:
-- How many customers hold each card category, and how many cards have been issued?
SELECT
    c.card_category,
    COUNT(cc.customer_card_id) AS cards_issued,
    COUNT(DISTINCT cc.customer_id) AS unique_cardholders
FROM cards AS c
LEFT JOIN customer_cards AS cc
    ON c.card_id = cc.card_id
GROUP BY c.card_category
ORDER BY cards_issued DESC;


-- Business Question 2:
-- Which card categories generate the highest approved purchase value?
SELECT
    c.card_category,
    COUNT(t.transaction_id) AS approved_purchase_count,
    SUM(t.transaction_amount) AS approved_purchase_value
FROM cards AS c
INNER JOIN customer_cards AS cc
    ON c.card_id = cc.card_id
INNER JOIN transactions AS t
    ON cc.customer_card_id = t.customer_card_id
WHERE t.transaction_status = 'Approved'
  AND t.transaction_type = 'Purchase'
GROUP BY c.card_category
ORDER BY approved_purchase_value DESC;


-- Business Question 3:
-- What is the average approved purchase amount for each card category?
SELECT
    c.card_category,
    COUNT(t.transaction_id) AS approved_purchase_count,
    ROUND(AVG(t.transaction_amount), 2) AS average_approved_purchase_amount
FROM cards AS c
INNER JOIN customer_cards AS cc
    ON c.card_id = cc.card_id
INNER JOIN transactions AS t
    ON cc.customer_card_id = t.customer_card_id
WHERE t.transaction_status = 'Approved'
  AND t.transaction_type = 'Purchase'
GROUP BY c.card_category
ORDER BY average_approved_purchase_amount DESC;


-- Business Question 4:
-- What is the transaction status distribution for each card category?
SELECT
    c.card_category,
    t.transaction_status,
    COUNT(*) AS transaction_count
FROM cards AS c
INNER JOIN customer_cards AS cc
    ON c.card_id = cc.card_id
INNER JOIN transactions AS t
    ON cc.customer_card_id = t.customer_card_id
GROUP BY
    c.card_category,
    t.transaction_status
ORDER BY
    c.card_category,
    transaction_count DESC;


-- Business Question 5:
-- What is the current status of issued cards by card category?
SELECT
    c.card_category,
    cc.card_status,
    COUNT(*) AS card_count
FROM cards AS c
INNER JOIN customer_cards AS cc
    ON c.card_id = cc.card_id
GROUP BY
    c.card_category,
    cc.card_status
ORDER BY
    c.card_category,
    cc.card_status;
