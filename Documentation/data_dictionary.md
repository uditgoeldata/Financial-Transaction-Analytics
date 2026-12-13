# Data Dictionary

This document describes the five core tables in the Financial Transaction Analytics database.

## 1. `customers`
One row per customer.

| Column | Description |
|---|---|
| `customer_id` | Unique customer identifier; primary key |
| `customer_name` | Customer name |
| `date_of_birth` | Customer date of birth |
| `gender` | Customer gender value in the synthetic data |
| `city` | Customer city |
| `joining_date` | Date the customer joined |

## 2. `cards`
One row per card product.

| Column | Description |
|---|---|
| `card_id` | Unique card product identifier; primary key |
| `card_name` | Card product name |
| `card_category` | Card category |
| `joining_fee` | Joining fee |
| `annual_fee` | Annual fee |
| `cashback_percentage` | Cashback percentage associated with the product |

## 3. `customer_cards`
One row per card issued to a customer.

| Column | Description |
|---|---|
| `customer_card_id` | Unique issued-card record; primary key |
| `customer_id` | Customer reference; foreign key to `customers` |
| `card_id` | Card product reference; foreign key to `cards` |
| `issue_date` | Date the card was issued |
| `card_status` | Active, Blocked, or Closed |
| `closure_date` | Date the card was closed, where applicable |

## 4. `merchants`
One row per merchant.

| Column | Description |
|---|---|
| `merchant_id` | Unique merchant identifier; primary key |
| `merchant_name` | Merchant name |
| `merchant_category` | Merchant business category |
| `city` | Merchant city |
| `country` | Merchant country |

## 5. `transactions`
One row per transaction attempt.

| Column | Description |
|---|---|
| `transaction_id` | Unique transaction identifier; primary key |
| `customer_card_id` | Issued-card reference; foreign key to `customer_cards` |
| `merchant_id` | Merchant reference; foreign key to `merchants` |
| `transaction_date` | Transaction date and time |
| `transaction_amount` | Transaction amount; purchases are positive and refunds/reversals are negative in this dataset |
| `currency_code` | Currency code; generated records use INR |
| `transaction_status` | Approved, Declined, or Pending |
| `transaction_type` | Purchase, Refund, or Reversal |
| `fraud_flag` | Whether the transaction was flagged for review |
| `fraud_confirmed` | Fraud review outcome: `TRUE` means confirmed fraud; `FALSE` means reviewed and not confirmed; `NULL` means no confirmation result is recorded. For flagged transactions, a `NULL` value represents a pending review in this dataset. For transactions that were not flagged, `NULL` means no fraud review outcome was recorded. |

## Relationships

- `customers.customer_id` → `customer_cards.customer_id` (one-to-many)
- `cards.card_id` → `customer_cards.card_id` (one-to-many)
- `customer_cards.customer_card_id` → `transactions.customer_card_id` (one-to-many)
- `merchants.merchant_id` → `transactions.merchant_id` (one-to-many)

The `customer_cards` table connects customers to card products and allows one customer to hold multiple card products.
