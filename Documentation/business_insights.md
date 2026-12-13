# Business Insights – Financial Transaction Analytics

## 1. Project Overview

This project analyses 150,000 synthetic financial transaction records using MySQL 8.0.

The analysis focuses on:
- Overall transaction performance
- Customer behaviour
- Card category performance
- Merchant performance
- Fraud monitoring
- Declined transactions

All figures and customer/merchant records are synthetic and are intended for analytical demonstration.

---

## 2. Overall Transaction Performance

| Metric | Result |
|---|---:|
| Total transaction attempts | 150,000 |
| Approved transactions | 137,926 |
| Declined transactions | 9,014 |
| Pending transactions | 3,060 |
| Approval rate | 91.95% |
| Decline rate | 6.01% |
| Pending rate | 2.04% |
| Approved purchase value | ₹3,320,630,321.58 |

**Key observations**

- Approximately 92% of transaction attempts were approved.
- Declined transactions represented 6.01% of total attempts.
- Pending transactions accounted for 2.04% and may require further processing or review.

## 3. Customer Behaviour Analysis

| Metric | Result |
|---|---:|
| Customers with at least one transaction | 73,553 |
| Average approved purchase value per transacting customer | ₹47,716.38 |

### Transaction frequency

| Transaction frequency | Customers |
|---|---:|
| 1–5 transactions | 72,327 |
| 6–10 transactions | 1,222 |
| 11–20 transactions | 4 |
| 20+ transactions | 0 |

**Key observations**

- Most transacting customers made between one and five transactions.
- A comparatively small group made more frequent transactions.
- Customer engagement and repeat usage could be areas for further investigation.

### City-level performance

Delhi recorded the highest approved purchase value among the cities visible in the analysis.

| City | Transacting customers | Approved purchase value |
|---|---:|---:|
| Delhi | 7,532 | ₹344,779,814.56 |
| Bangalore | 7,402 | ₹334,375,950.99 |
| Pune | 7,327 | ₹331,794,472.70 |
| Chandigarh | 7,406 | ₹331,287,736.64 |
| Kolkata | 7,369 | ₹332,347,718.89 |
| Chennai | 7,318 | ₹331,662,773.55 |

## 4. Card Category Performance

### Approved purchase performance

| Card category | Cardholders | Approved transactions | Approved purchase value |
|---|---:|---:|---:|
| Platinum | 30,655 | 53,113 | ₹1,333,476,592.16 |
| Silver | 16,631 | 26,472 | ₹664,137,147.04 |
| Diamond | 16,654 | 26,506 | ₹662,909,119.54 |
| Gold | 16,465 | 26,280 | ₹661,070,462.84 |

### Average approved purchase amount

| Card category | Average purchase amount |
|---|---:|
| Gold | ₹25,118.24 |
| Platinum | ₹25,106.41 |
| Silver | ₹25,088.29 |
| Diamond | ₹25,009.78 |

**Key observations**

- Platinum accounts for the largest number of cardholders and approved transactions in this dataset.
- Platinum also records the highest approved purchase value.
- Average purchase amounts are relatively close across the four categories.

### Card status

The card status analysis groups cards into Active, Closed and Blocked categories. This helps assess the distribution of issued cards and their current status.

## 5. Merchant Performance Analysis

### Approved purchase value by merchant category

| Merchant category | Approved transactions | Approved purchase value |
|---|---:|---:|
| E-commerce | 25,678 | ₹641,848,308.74 |
| Food & Dining | 19,467 | ₹489,794,596.00 |
| Grocery | 19,334 | ₹484,864,176.21 |
| Travel | 16,086 | ₹403,096,633.86 |
| Transport | 13,010 | ₹327,169,341.98 |
| Fashion | 9,707 | ₹242,225,798.30 |
| Electronics | 9,651 | ₹240,411,603.10 |
| Entertainment | 6,657 | ₹166,195,896.01 |
| Fuel | 6,380 | ₹162,751,371.92 |
| Healthcare | 5,881 | ₹149,151,735.11 |
| Jewellery | 520 | ₹13,120,860.35 |

**Key observations**

- E-commerce generated the highest approved purchase value.
- Food & Dining and Grocery were the next two largest categories.
- Jewellery recorded the lowest approved purchase value among the listed categories.

### Average purchase amount by merchant category

Fuel recorded the highest average approved purchase amount at ₹25,509.62, followed by Healthcare at ₹25,361.63.

Average purchase amounts were relatively similar across most merchant categories.

### Merchant-level performance

The top 10 merchants were ranked by approved purchase value. Merchant-level analysis helps identify the merchants contributing the highest transaction value.

The dataset includes fictional Merchant Hub records alongside selected brand names. Their presence does not imply actual commercial partnerships.

## 6. Declined Transaction Analysis

### Decline rate by merchant category

| Merchant category | Decline rate |
|---|---:|
| Jewellery | 6.82% |
| Electronics | 6.41% |
| Entertainment | 6.34% |
| Travel | 6.22% |
| Grocery | 6.03% |
| Fuel | 6.03% |
| E-commerce | 5.92% |
| Fashion | 5.87% |
| Healthcare | 5.86% |
| Food & Dining | 5.83% |
| Transport | 5.82% |

**Key observations**

- Jewellery recorded the highest decline rate at 6.82%.
- Transport recorded the lowest decline rate at 5.82%.
- The difference between categories is relatively small, so further investigation would be needed before drawing conclusions about the causes.

### Merchant-level declines

The top 10 merchants were also identified based on declined transaction count to help identify merchants that may require further investigation.

## 7. Fraud Analysis

### Overall fraud summary

| Metric | Result |
|---|---:|
| Total transactions | 150,000 |
| Flagged transactions | 3,044 |
| Confirmed fraud transactions | 740 |
| Flagged transaction rate | 2.03% |
| Confirmed fraud rate | 0.49% |
| Flagged-to-confirmed rate | 24.31% |

### Fraud review status

| Fraud review status | Transactions |
|---|---:|
| Not Flagged | 146,956 |
| Flagged – Not Confirmed | 1,379 |
| Flagged – Pending Review | 925 |
| Confirmed Fraud | 740 |

**Key observations**

- 3,044 transactions were flagged for review.
- 740 flagged transactions were confirmed as fraud.
- Approximately 24.31% of flagged transactions were confirmed as fraud.
- The remaining flagged transactions were either pending review or not confirmed.

### Merchant category fraud analysis

The analysis compares flagged and confirmed fraud transactions across merchant categories. This helps identify where fraud monitoring may deserve closer attention.

### Monthly fraud analysis

Monthly trends were analysed using transaction counts, flagged counts, confirmed fraud counts and confirmed fraud rates.

**Important:** A flagged transaction is not automatically confirmed fraud. The two statuses are treated separately in this project.

The recorded transaction amount associated with confirmed fraud is not necessarily the actual financial loss.

## 8. Business Recommendations

Based on the synthetic analysis:

1. **Improve transaction monitoring:** Investigate the reasons behind declined transactions and monitor categories with relatively higher decline rates.
2. **Strengthen fraud review:** Prioritise flagged transactions while ensuring pending cases receive appropriate review.
3. **Understand customer engagement:** Study the large group of customers with relatively low transaction frequency to identify opportunities for improved engagement.
4. **Monitor card performance:** Continue evaluating card categories using transaction volume, approved purchase value and card status.
5. **Review merchant performance:** Use merchant-level transaction and decline analysis to identify unusual patterns and opportunities for further investigation.

These are analytical recommendations based on the generated dataset, not conclusions about real customers or financial institutions.

---

## 9. Limitations

- All customer, merchant and transaction records are synthetic.
- Transaction values are represented in INR.
- The dataset uses a simplified financial transaction model.
- Fraud confirmation is represented using the available `fraud_flag` and `fraud_confirmed` fields.
- Recorded transaction amounts should not be interpreted as actual fraud losses.
- Findings should not be generalised to real financial institutions or industry benchmarks.

## 10. Tools Used

- MySQL 8.0
- MySQL Workbench
- SQL: Joins, aggregations, subqueries, CASE statements, date functions and data analysis
- GitHub for project version control and documentation
