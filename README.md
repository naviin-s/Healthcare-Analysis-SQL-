Healthcare Patient & Hospital Operations Analysis 
SQL Data Analytics Project | MySQL

1. Project Overview

The Healthcare Patient & Hospital Operations Analysis project focuses on analyzing hospital operational data using MySQL. The project explores patient demographics, appointment trends, doctor performance, treatment costs, and billing activities to derive meaningful business insights.

The objective is to demonstrate SQL skills by performing data cleaning, database management, relational analysis, and advanced business analysis using SQL queries.

2. Project Objectives

- Analyze patient demographics and registration trends.
- Understand appointment patterns and patient visit reasons.
- Evaluate doctor workload and specialization-wise performance.
- Analyze treatment types and associated costs.
- Examine billing trends, payment methods, and revenue distribution.
- Apply advanced SQL techniques to derive business insights.

3. Tools & Technologies

- Database: MySQL
- IDE: MySQL Workbench
- Language: SQL
- Techniques: Data Cleaning, Joins, Subqueries, CTEs, Window Functions, Aggregate Functions

4. Database Structure

The project contains five relational tables:

| Table | Description |
|---|---|
| `patients` | Patient personal and registration details |
| `doctors` | Doctor information and specializations |
| `appointments` | Patient appointment records |
| `treatments` | Treatment details and associated costs |
| `billings` | Billing and payment information |

Database Relationships

- `appointments.patient_id` → `patients.patient_id`
- `appointments.doctor_id` → `doctors.doctor_id`
- `treatments.appointment_id` → `appointments.appointment_id`
- `billings.patient_id` → `patients.patient_id`
- `billings.treatment_id` → `treatments.treatment_id`

5. Data Cleaning & Preparation

The following data preparation activities were performed:

- Checked for missing and NULL values.
- Validated duplicate records and unique identifiers.
- Checked date fields for invalid values.
- Corrected data types for date and time columns.
- Converted contact and phone numbers into appropriate VARCHAR formats.
- Standardized ID columns.
- Converted treatment costs and billing amounts into DECIMAL data types.
- Created primary keys and foreign key constraints.
- Verified relationships between the five tables.

6. Business Analysis & SQL Queries

A total of 35 SQL queries were developed across five business analysis categories, including basic and advanced SQL techniques.

6.1 Patient Analysis

Basic Analysis 
- Total patient count.
- Gender-wise patient distribution.
- Age-group-wise patient distribution.
- Insurance provider-wise patient count.
- Year-wise patient registration trends.

Advanced Analysis
- Age-group analysis using CTEs.
- Ranking insurance providers using DENSE_RANK().
- Cumulative monthly patient registrations using window functions.

6.2 Appointment Analysis

Basic Analysis
- Total appointment count.
- Appointment status distribution.
- Monthly appointment trends.
- Most common reasons for visits.

Advanced Analysis
- Appointment status percentage analysis.
- Month-on-month appointment growth using LAG().
- Ranking common reasons for visits.

6.3 Doctor Analysis

Basic Analysis
- Doctor-wise appointment count.
- Specialization-wise appointment analysis.
- Top five busiest doctors.

Advanced Analysis 
- Ranking doctors based on appointment count.
- Identifying the top-performing doctor in each specialization.
- Comparing doctor appointments against specialization averages.

6.4 Treatment Analysis

Basic Analysis
- Total treatment cost.
- Treatment type-wise analysis.
- Average treatment cost.
- Highest-cost treatments.

Advanced Analysis 
- Ranking treatment types by total cost.
- Identifying the highest-cost treatment in each category.
- Calculating cumulative treatment costs using window functions.

6.5 Billing & Revenue Analysis

Basic Analysis 
- Total billing amount.
- Payment status distribution.
- Payment method-wise revenue.
- Monthly billing trends.

Advanced Analysis  
- Month-on-month billing growth using LAG().
- Ranking patients based on total billed amount.
- Payment status-wise revenue contribution.

7. SQL Concepts Demonstrated

- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate Functions: COUNT(), SUM(), AVG(), MIN(), MAX()
- Joins: INNER JOIN, LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- CASE Statements
- Window Functions
- ROW_NUMBER(), RANK(), DENSE_RANK()
- LAG()
- Running Totals
- Percentage Calculations

8. Key Business Insights

The analysis is designed to identify:

- Patient demographic and registration patterns.
- Appointment distribution and monthly growth.
- Doctor workload and specialization performance.
- Treatment cost patterns and expensive procedures.
- Billing trends and payment status distribution.

9. Project Outcome

This project demonstrates practical SQL application in a healthcare operations scenario. It showcases the ability to clean and structure relational data, establish database relationships, perform business-oriented analysis, and use advanced SQL techniques to generate actionable insights.

10. Author

Naveen S  
Aspiring Data Analyst

**Skills:** SQL | MySQL | Power BI | Advanced Excel | Tableau | Python | Statistics
