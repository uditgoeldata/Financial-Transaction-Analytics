
-- Financial Transaction Analytics
-- Database Schema
-- MySQL 8.0+
--
-- Creates the database and its five tables.
-- Does not insert any data.
-- Intended for a fresh database environment.
-- Does not drop or delete existing tables.

CREATE DATABASE IF NOT EXISTS Financial_Transaction_Analytics;

USE Financial_Transaction_Analytics;


-- 1. Customers: one row per customer

CREATE TABLE customers (
    customer_id INT NOT NULL AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    date_of_birth DATE DEFAULT NULL,
    gender VARCHAR(20) DEFAULT NULL,
    city VARCHAR(100) DEFAULT NULL,
    joining_date DATE NOT NULL,
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 2. Cards: one row per card product

CREATE TABLE cards (
    card_id INT NOT NULL AUTO_INCREMENT,
    card_name VARCHAR(100) NOT NULL,
    card_category VARCHAR(50) NOT NULL,
    joining_fee DECIMAL(10,2) DEFAULT 0.00,
    annual_fee DECIMAL(10,2) DEFAULT 0.00,
    cashback_percentage DECIMAL(5,2) DEFAULT 0.00,
    PRIMARY KEY (card_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 3. Merchants: one row per merchant

CREATE TABLE merchants (
    merchant_id INT NOT NULL AUTO_INCREMENT,
    merchant_name VARCHAR(150) NOT NULL,
    merchant_category VARCHAR(100) NOT NULL,
    city VARCHAR(100) DEFAULT NULL,
    country VARCHAR(100) DEFAULT NULL,
    PRIMARY KEY (merchant_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 4. Customer Cards: connects customers and card products

CREATE TABLE customer_cards (
    customer_card_id INT NOT NULL AUTO_INCREMENT,
    customer_id INT NOT NULL,
    card_id INT NOT NULL,
    issue_date DATE NOT NULL,
    card_status VARCHAR(20) NOT NULL DEFAULT 'Active',
    closure_date DATE DEFAULT NULL,

    PRIMARY KEY (customer_card_id),

    KEY fk_customer (customer_id),
    KEY fk_card (card_id),

    CONSTRAINT fk_card
        FOREIGN KEY (card_id)
        REFERENCES cards (card_id),

    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),

    CONSTRAINT chk_card_status
        CHECK (card_status IN ('Active', 'Blocked', 'Closed')),

    CONSTRAINT chk_closure_date
        CHECK (
            (card_status = 'Closed' AND closure_date IS NOT NULL)
            OR
            (card_status <> 'Closed' AND closure_date IS NULL)
        )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 5. Transactions: one row per transaction attempt

CREATE TABLE transactions (
    transaction_id INT NOT NULL AUTO_INCREMENT,
    customer_card_id INT NOT NULL,
    merchant_id INT NOT NULL,
    transaction_date DATETIME NOT NULL,
    transaction_amount DECIMAL(18,2) NOT NULL,
    currency_code VARCHAR(3) NOT NULL DEFAULT 'INR',
    transaction_status VARCHAR(20) NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    fraud_flag TINYINT(1) NOT NULL DEFAULT 0,
    fraud_confirmed TINYINT(1) DEFAULT NULL,

    PRIMARY KEY (transaction_id),

    KEY fk_transaction_customer_card (customer_card_id),
    KEY fk_transaction_merchant (merchant_id),

    CONSTRAINT fk_transaction_customer_card
        FOREIGN KEY (customer_card_id)
        REFERENCES customer_cards (customer_card_id),

    CONSTRAINT fk_transaction_merchant
        FOREIGN KEY (merchant_id)
        REFERENCES merchants (merchant_id),

    CONSTRAINT chk_fraud_confirmation
        CHECK (fraud_confirmed IS NULL OR fraud_flag = TRUE),

    CONSTRAINT chk_transaction_status
        CHECK (transaction_status IN ('Approved', 'Declined', 'Pending')),

    CONSTRAINT chk_transaction_type
        CHECK (transaction_type IN ('Purchase', 'Refund', 'Reversal'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
