-- Financial Transaction Analytics
-- Analysis 3: Customer Behaviour Analysis
-- Database: Financial_Transaction_Analytics
-- SQL dialect: MySQL 8.0+

USE Financial_Transaction_Analytics;


-- Business Question 4:
-- How frequently do customers transact?

SELECT
    CASE
        WHEN transaction_count BETWEEN 1 AND 5
            THEN '1-5 Transactions'
        WHEN transaction_count BETWEEN 6 AND 10
            THEN '6-10 Transactions'
        WHEN transaction_count BETWEEN 11 AND 20
            THEN '11-20 Transactions'
        ELSE '20+ Transactions'
    END AS transaction_frequency,
    COUNT(*) AS customer_count
FROM (
    SELECT
        cc.customer_id,
        COUNT(t.transaction_id) AS transaction_count
    FROM customer_cards cc
    INNER JOIN transactions t
        ON cc.customer_card_id = t.customer_card_id
    GROUP BY cc.customer_id
) AS customer_activity
GROUP BY transaction_frequency
ORDER BY MIN(transaction_count);

-- Business Question 5:
-- Which cities generate the highest approved purchase value?

SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS transacting_customers,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(
        SUM(
            CASE
                WHEN t.transaction_status = 'Approved'
                 AND t.transaction_type = 'Purchase'
                THEN t.transaction_amount
                ELSE 0
            END
        ), 2
    ) AS approved_purchase_value
FROM customers c
INNER JOIN customer_cards cc
    ON c.customer_id = cc.customer_id
INNER JOIN transactions t
    ON cc.customer_card_id = t.customer_card_id
GROUP BY c.city
ORDER BY approved_purchase_value DESC;

