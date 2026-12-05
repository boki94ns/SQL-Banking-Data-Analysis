# SQL Banking Data Analysis

## Project Overview
This project explores banking and financial data using MySQL. It includes 10 analytical tasks covering loan performance, customer demographics, account activity, regional loan distribution, and card expiration management.

## Project Objectives
- Analyze historical loan trends and repayment status.
- Evaluate account-level loan activity.
- Explore customer demographics and regional loan distribution.
- Identify customers based on business criteria.
- Implement a stored procedure for card expiration monitoring.

## Tools & Technologies
- MySQL 8.0+ (window functions and stored procedures)
- SQL and relational databases
- GitHub

## Database Structure
| Table | Description |
|---|---|
| `loan` | Loan information and repayment status |
| `account` | Bank account information |
| `client` | Customer demographics |
| `disp` | Customer-account relationships |
| `district` | Regional information |
| `card` | Bank card information |

## Business Questions & Analysis
| Task | Analysis |
|---|---|
| 01 | Historical analysis of granted loans |
| 02 | Loan repayment status distribution |
| 03 | Account-level loan analysis |
| 04 | Regular repayment status by gender |
| 05 | Customer demographics and average age (reference year: 2024) |
| 06 | Regional loan distribution |
| 07 | Regional share of qualifying loan amounts |
| 08 | Customer selection based on business criteria |
| 09 | Investigation of empty query results |
| 10 | Card expiration monitoring |

## SQL Skills Demonstrated
- Aggregation: `SUM()`, `AVG()`, `COUNT()`
- Filtering and grouping: `WHERE`, `HAVING`, `IN`, `BETWEEN`, `GROUP BY`
- Table relationships: `INNER JOIN`, `LEFT JOIN`
- Sorting: `ORDER BY`
- Hierarchical aggregation: `WITH ROLLUP`
- Window functions: `OVER()`
- Date manipulation: `EXTRACT()`, `YEAR()`, `ADDDATE()`
- Stored procedures, table creation and data manipulation

## Key Findings
- The script classifies statuses A and C as regular repayment and B and D as problematic repayment.
- Regional aggregation calculates each district's share of qualifying loan amounts.
- According to the comments in the SQL script, no customers satisfy all three selection criteria: birth after 1990, balance above 1,000, and more than five loans.
- The script identifies two independent reasons for the empty result: no customers born after 1990 and no customers with more than five loans.

These findings are based on the SQL script and its comments; results have not been independently verified against the database.

## Automation – Card Expiration Monitoring
The `cards_at_expiration` stored procedure accepts a reference date, calculates expiration dates assuming three-year card validity, and selects cards expiring from that date through seven days later (inclusive). It refreshes a dedicated table containing customer IDs, card IDs, expiration dates and location information each time it runs.

## Repository Structure
- `Final_project.sql` — SQL analysis and stored procedure.
- `README.md` — Project documentation.

## How to Run
1. Install MySQL 8.0 or later.
2. Obtain and import the required banking database (not included in the supplied SQL file).
3. Open `Final_project.sql` and verify the database name `financial4_182`.
4. Execute the script with permissions to create tables and stored procedures.
5. Review query results and the card expiration table.

## Conclusion
This project demonstrates practical SQL skills in banking analytics, combining financial reporting, customer segmentation, regional analysis and database automation.
