# AML Transaction Monitoring & Investigation Dashboard

An end-to-end **AML Transaction Monitoring portfolio project** built with **MySQL, SQL, Power BI, and DAX**.

The project demonstrates how customer and transaction data can be analyzed to identify monitoring indicators, prioritize customers for review, and support customer-level investigation.

---

## Project Objective

The objective of this project is to simulate a practical AML transaction-monitoring workflow by answering three key questions:

1. **What is happening across the transaction portfolio?**
2. **Which customers require greater review priority?**
3. **What does the selected customer's transaction activity look like in detail?**

---

## Tools Used

- **MySQL**
- **SQL**
- **Power BI**
- **DAX**
- **AML Transaction Monitoring concepts**

---

# Dashboard

The Power BI dashboard contains three pages.

## 1. Executive Overview

Provides a high-level view of transaction activity and customer risk.

Key metrics and analysis include:

- Total Transactions
- Total Transaction Value
- Average Transaction Value
- Total Customers
- High-Value Transactions
- Structuring-Like Transactions
- Risk-Country Transactions
- Monthly Transaction Trend
- Transaction Type Analysis
- Customers by Risk Level
- Top Customers by Transaction Value

![Executive Overview](Dashboard/Executive_Overview.png)

---

## 2. AML Risk & Monitoring

Focuses on customers and activity that may require additional review.

The page includes:

- Flagged Customers
- High-Value Transactions
- Structuring-Like Transactions
- Risk-Country Transactions
- PEP Customers
- Monitoring Indicators by Customer
- International Transaction Exposure
- Customer Investigation Priority

![AML Risk & Monitoring](Dashboard/AML_Risk_Monitoring.png)

---

## 3. Customer Investigation

Provides a customer-level investigation view.

An analyst can select a customer and review:

- Customer Country
- Customer Risk Rating
- Customer Type
- PEP Status
- Total Transactions
- Total Transaction Value
- Average Transaction Value
- Investigation Priority
- High-Value Activity
- Structuring-Like Activity
- Risk-Country Activity
- Transaction History

![Customer Investigation](Dashboard/Customer_Investigation.png)

---

# SQL Analysis

SQL was used to analyze transaction activity and build the monitoring logic behind the dashboard.

The project includes the following analysis:

1. Overall Transaction KPIs
2. Transaction Type Analysis
3. Monthly Transaction Trend
4. Top Customers by Transaction Value
5. High-Value Transaction Analysis
6. Structuring-Like Transaction Analysis
7. Selected Risk-Country Analysis
8. Customer Monitoring Indicators
9. Investigation Priority Score

The complete SQL analysis is available here:

**[View SQL Analysis](SQL/AML_Transaction_Monitoring_Analysis.sql)**

---

# AML Monitoring Logic

## High-Value Activity

Transactions with an amount of **10,000 or more** are used as an illustrative high-value monitoring indicator.

```sql
CASE
    WHEN amount >= 10000 THEN 1
    ELSE 0
END
```

## Structuring-Like Activity

Transactions between **8,500 and below 10,000** are used as an illustrative near-threshold monitoring scenario.

```sql
CASE
    WHEN amount >= 8500 AND amount < 10000 THEN 1
    ELSE 0
END
```

## Geographic-Risk Exposure

Selected countries in the sample dataset are used to demonstrate how geographic-risk exposure can be incorporated into transaction monitoring.

## PEP Status

PEP status is incorporated as an additional customer-risk factor when prioritizing customer review.

## Investigation Priority

Customer risk, PEP status, and transaction-monitoring indicators are combined into an illustrative **Investigation Priority Score**.

The purpose of the score is to demonstrate how multiple risk indicators can be brought together to help prioritize customers for further review.

---

# Investigation Workflow

The project follows a simple analytical workflow:

**Transaction Data**  
↓  
**SQL Analysis**  
↓  
**Monitoring Indicators**  
↓  
**Customer-Level Aggregation**  
↓  
**Investigation Prioritization**  
↓  
**Customer Investigation in Power BI**

This allows the dashboard to move from a portfolio-level overview to individual customer investigation.

---

# Key Skills Demonstrated

### SQL
- JOINs
- GROUP BY
- CASE statements
- Conditional aggregation
- WHERE and HAVING
- Customer-level transaction profiling
- KPI calculations
- Risk-indicator analysis

### Power BI
- KPI Cards
- Slicers
- Trend Analysis
- Customer Risk Analysis
- Top-N Analysis
- Investigation Tables
- Interactive Customer Filtering

### DAX
- KPI Measures
- Monitoring Counts
- Customer-Level Measures
- Investigation Priority Measures

### AML / Financial Crime
- Transaction Monitoring
- Customer Risk Analysis
- PEP Risk Context
- Geographic Risk Context
- Monitoring Indicators
- Risk-Based Investigation Prioritization
- Customer Transaction Review

---

# Important Project Assumptions

This is a **synthetic portfolio project created for learning and demonstration purposes**.

The transaction thresholds, selected country examples, and investigation-priority logic used in this project are illustrative assumptions.

They should **not** be interpreted as:

- Universal AML regulatory thresholds
- A formal financial-institution monitoring model
- Proof that a customer or transaction is suspicious

In a real financial institution, monitoring scenarios and escalation criteria would be determined by internal policies, regulatory requirements, risk appetite, scenario tuning, validation, and governance.

---

# Repository Structure

```text
AML-Transaction-Monitoring-Project/
│
├── README.md
│
├── SQL/
│   └── AML_Transaction_Monitoring_Analysis.sql
│
└── Dashboard/
    ├── Executive_Overview.png
    ├── AML_Risk_Monitoring.png
    └── Customer_Investigation.png
```

---

## Project Summary

This project demonstrates the use of **SQL and Power BI to support an AML transaction-monitoring workflow**, from portfolio-level transaction analysis to risk-based customer prioritization and individual customer investigation.
