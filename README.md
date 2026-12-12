# Hospital Emergency Management System

## Project Overview
The Hospital Emergency Management System is a SQL-based database project developed using MySQL. It is designed to manage basic hospital information, including patient records, doctor details, emergency cases, admissions, and treatment records.

The project demonstrates how relational databases can be used to organize hospital data and retrieve useful information through SQL queries.

## Technologies Used
- MySQL
- SQL

## Database Structure

The database is named `HospitalDB` and contains five tables:

| Table | Description |
|---|---|
| Patients | Stores patient details such as name, age, gender, contact, and blood group. |
| Doctors | Stores doctor details, specialization, contact, and availability. |
| EmergencyCases | Stores emergency type, severity, assigned doctor, and case status. |
| Admissions | Stores patient admission and discharge details. |
| Treatments | Stores treatment descriptions, dates, assigned doctors, and costs. |

## SQL Concepts Implemented

- Database and table creation
- Primary keys and foreign keys
- Data insertion and modification using `INSERT` and `UPDATE`
- Data retrieval using `SELECT`
- Filtering records using `WHERE`
- Aggregate functions such as `COUNT()`, `SUM()`, `AVG()`,