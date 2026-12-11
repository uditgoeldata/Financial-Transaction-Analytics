# Financial Transaction Analytics

## Project overview
This portfolio project uses a fictional financial transaction dataset to analyse transaction performance, customer behaviour, card performance, merchant performance, fraud indicators, and declined transactions.

The project uses **MySQL 8.0+** for database creation, data validation, and business analysis. Power BI may be added later as a separate reporting layer.

## Dataset
The database contains five tables:

- `customers` — customer profile and joining information.
- `cards` — card product details, fees, and cashback percentage.
- `customer_cards` — records of cards issued to customers.
- `merchants` — merchant names, categories, and locations.
- `transactions` — individual transaction attempts and their attributes.

The synthetic dataset was designed with approximately:
- 100,000 customers
- 5 card products
- 134,905 customer-card records
- 120 merchants
- 150,000 transaction records

All data is synthetic and created for educational and portfolio purposes. It does not represent real customers, financial activity, or any actual financial institution.

## Business analyses
The SQL analysis scripts cover:

1. Overall transaction performance
2. Monthly transaction performance
3. Customer behaviour
4. Card performance
5. Merchant performance
6. Fraud analysis
7. Declined transaction analysis

## Repository structure
```text
Financial_Transaction_Analytics/
├── README.md
├── SQL/
│   ├── 01_database_schema.sql
│   ├── 02_data_validation.sql
│   ├── 03_overall_transaction_analysis.sql
│   ├── 04_monthly_transaction_analysis.sql
│   ├── 05_customer_behaviour_analysis.sql
│   ├── 06_card_performance_analysis.sql
│   ├── 07_merchant_performance_analysis.sql
│   ├── 08_fraud_analysis.sql
│   └── 09_declined_transaction_analysis.sql
├── Documentation/
│   ├── data_dictionary.md
│   └── business_insights.md
└── PowerBI/
    └── (to be added later, if completed)
```

## How to run
1. Install MySQL 8.0 or later.
2. Create the database and tables using the schema script.
3. Load the synthetic data using the data-generation scripts or source files supplied with the project.
4. Run the data-validation script.
5. Run the analysis scripts in numerical order.

Update the script paths and loading instructions if your final data-generation workflow differs.

## Key definitions
- **Transaction attempt:** One row in the `transactions` table.
- **Approved purchase value:** Sum of `transaction_amount` where `transaction_status = 'Approved'` and `transaction_type = 'Purchase'`.
- **Flagged transaction:** A transaction where `fraud_flag = TRUE`.
- **Confirmed fraud:** A transaction where `fraud_confirmed = TRUE`.
- **Decline rate:** Declined transaction attempts divided by all transaction attempts, multiplied by 100.

## Important modelling notes and limitations
- One row in `transactions` represents one transaction attempt.
- `customer_cards` links customers to card products and is referenced by transactions.
- The project uses INR transaction records; no foreign-exchange conversion analysis is included.
- Fraud flags and confirmation statuses are synthetic and should not be interpreted as real-world fraud benchmarks.
- The project is designed as a simplified portfolio exercise. It does not model every operational rule of a real card issuer.
- Add only findings that have been verified from the actual query outputs. Do not describe illustrative or assumed values as project results.

## Project status
- MySQL schema and synthetic data: created.
- Data validation: performed; retain the validation SQL and actual outputs as supporting evidence.
- SQL business analysis: scripts prepared and executed.
- Business findings and GitHub publication: to be finalised.
- Power BI report: optional later phase.
