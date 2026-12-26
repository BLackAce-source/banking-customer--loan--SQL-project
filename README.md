# Banking Customer and Loan Management System (MySQL)

A relational database project that models the core operations of a retail bank: branches, customers, accounts, transactions and loans. It includes a full schema, 7 CSV data files (sample data) and 10 SQL queries that answer real banking questions, such as KYC compliance, loan portfolio and overdue EMIs.

**Built by:** Neeraj Singh Bohra, MBA (AI and Data Science), Graphic Era Hill University

## Tools Used

- MySQL 8 and MySQL Workbench
- SQL: joins, subqueries, aggregation, `CASE`, date functions
- CSV import using the Table Data Import Wizard

## Database Design

The database is called `BANKING_CUSTOMER` and has 7 tables.

| Table | What it stores | Rows |
|---|---|---|
| `BRANCH` | Branch name, IFSC code, city, state | 6 |
| `CUSTOMER` | Personal details, PAN, KYC status | 900 |
| `ACCOUNT` | Savings and current accounts, balance, status | 900 |
| `TRANSACTIONS` | Deposits, withdrawals, EMIs and transfers | 5,959 |
| `LOAN_TYPE` | Loan products (Personal, Home, Education, Vehicle) | 4 |
| `LOAN` | Loan applications, principal, rate, tenure, EMI, status | 150 |
| `LOAN_PAYMENT` | EMI schedule with due, paid and overdue status | 6,612 |

**Relationships:** A customer has accounts, and each account belongs to a branch. Transactions belong to an account. A loan belongs to a customer, an account and a loan type. Loan payments belong to a loan.

**Design features:** primary keys and foreign keys, `UNIQUE` constraints (IFSC, PAN, email, account number), `CHECK` constraints (balance, amount, principal and tenure must be valid), `ENUM` columns for fixed values (KYC status, account type, loan status) and `DECIMAL(15,2)` for all money columns.

## About the Data

All data is **fake sample data** created for learning. The emails use `example.com`, and the PAN numbers and phone numbers are random. No real customer information is included. The data covers transactions from February 2024 to November 2026.

## How to Run This Project

1. Open MySQL Workbench and run `schema.sql`. This creates the `BANKING_CUSTOMER` database and all 7 tables.
2. Import the CSV files from the `data/` folder using **Table Data Import Wizard** (right-click the table, then choose it). Import in this order, because of the foreign keys:
   1. `BRANCH`
   2. `CUSTOMER`
   3. `LOAN_TYPE`
   4. `ACCOUNT`
   5. `LOAN`
   6. `TRANSACTIONS`
   7. `LOAN_PAYMENT`
3. Run `queries.sql` to see all the analysis.

If the wizard shows a date error, change the dates in the CSV to `YYYY-MM-DD` format. Column names in the CSV header must match the table columns.

## Queries Included

| # | Business question |
|---|---|
| 1 | How many accounts and what average balance for each account type in every branch? |
| 2 | What share of customers is KYC verified, pending or rejected? |
| 3 | How are customers spread across age groups? |
| 4 | Which accounts have a balance above the bank's average? |
| 5 | What does the active loan portfolio look like by loan type? |
| 6 | Who are the top 5 customers by total deposits? |
| 7 | Which branches have the most overdue EMIs? |
| 8 | How do monthly deposits compare with withdrawals? |
| 9 | How many loans are active, closed, rejected or still applied? |
| 10 | How much money is held by customers with unverified KYC, by branch? |

## Key Findings

- **KYC:** 807 customers (89.7%) are verified, 71 (7.9%) are pending and 22 (2.4%) are rejected.
- **Loan portfolio:** There are 80 active loans with total principal of about ₹9.13 crore. Home loans are the largest part, with 18 loans worth ₹5.57 crore.
- **Loan outcomes:** Of 150 loan applications, 53.3% are active, 18.0% closed, 16.7% rejected and 12.0% still at the applied stage.
- **Overdue EMIs:** There are 32 overdue EMIs worth ₹7.05 lakh. Dehradun Main has the highest number (8 EMIs, ₹1.78 lakh).
- **KYC risk:** 93 accounts belong to customers with pending or rejected KYC, holding about ₹26.5 lakh. Haridwar has the highest amount (₹6.56 lakh).
- **Compliance check:** Every loan in the data belongs to a KYC-verified customer. No loan was given to an unverified customer.
- **Cash flow:** Deposits are higher than withdrawals in every month, so net flow is positive throughout. The fall in amounts after mid-2026 comes from how the sample data was created and is not a real business trend.

## Skills Shown

Database design and normalisation, constraints and data integrity, importing data, multi-table joins, subqueries, aggregation, conditional logic with `CASE`, date handling and turning data into business insights.

## Possible Improvements

- Add triggers that record every balance change in an audit log.
- Write a stored procedure for money transfers using `START TRANSACTION` and `COMMIT`.
- Build a Power BI dashboard on top of this database.

## Contact

- LinkedIn: www.linkedin.com/in/neeraj-singh-bohra

- GitHub: https://github.com/BLackAce-source
