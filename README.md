# ✈️ Airline Flights Analysis Using SQL

## 📌 Project Overview

This project demonstrates an end-to-end SQL workflow using an airline flights dataset. It includes data cleaning, data transformation, temporal data analysis, and exploratory data analysis (EDA) to generate meaningful business insights.

The project showcases practical SQL skills that are commonly used by Data Analysts when working with real-world datasets.

---

## 🎯 Project Objective

The objective of this project is to clean, transform, and analyze an airline flights dataset using MySQL.

The project focuses on converting raw data into a structured format, performing data transformations, handling temporal data, and solving business-related questions using SQL.

The primary goal is to demonstrate practical SQL skills that are commonly required in Data Analyst roles.

## 📂 Dataset Information

- **Dataset:** Airline Flights Dataset
- **File Format:** CSV
- **Database:** MySQL
- **Rows:** 10,000+ 
- **Columns:** 10+

## 🛠️ Tools Used

- **Database:** MySQL
- **Query Tool:** MySQL Workbench
- **Version Control:** Git
- **Repository Hosting:** GitHub
- **Documentation:** Markdown

## 💻 SQL Concepts Used

### Data Definition Language (DDL)
- CREATE DATABASE
- CREATE TABLE
- ALTER TABLE

### Data Manipulation Language (DML)
- UPDATE
- DELETE

### Data Cleaning
- UPDATE
- REPLACE()
- TRIM()
- LOWER()
- CAST()

### String Functions
- SUBSTRING_INDEX()
- REPLACE()
- TRIM()
- LOWER()

### Conditional Logic
- CASE Statement

### Date & Time Functions
- STR_TO_DATE()
- DATE_FORMAT()
- Temporal Data Functions

### Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MAX()
- MIN()

### Query Clauses
- WHERE
- GROUP BY
- HAVING
- ORDER BY

### Exploratory Data Analysis (EDA)
- Business Queries
- Data Summarization
- Trend Analysis

## 🧹 Data Cleaning Process

The following data cleaning and transformation steps were performed to prepare the dataset for analysis:

- Standardized text values using `LOWER()`.
- Removed unnecessary spaces using `TRIM()`.
- Converted flight duration from text format (e.g., `5h 20m`) into total minutes.
- Extracted departure and arrival times into separate columns.
- Converted date columns into appropriate date format using MySQL date functions.
- Created new columns to store transformed values.
- Updated existing records after validating transformations using `SELECT` queries.
- Improved data consistency to support accurate business analysis.

## 📊 Business Questions Solved

The project answers business-oriented questions such as:

- What is the average flight duration?
- Which airlines operate the highest number of flights?
- What are the busiest routes?
- How are flights distributed across different times of the day?
- Which flights have the longest and shortest durations?
- Airline-wise flight performance analysis.
- And many more.

## 🚧 Challenges Faced

During the project, several real-world data challenges were encountered and resolved, including:

- Converting flight duration stored as text into numeric values.
- Handling flights with different duration formats.
- Extracting departure and arrival times from raw text columns.
- Resolving SQL data type conversion issues while updating transformed values.
- Validating transformations before applying updates to the dataset.

These challenges helped strengthen debugging and SQL problem-solving skills.

## 📈 Key Insights

The project demonstrates how SQL can be used to transform raw airline data into meaningful business information.

Some of the key outcomes include:

- Standardized and cleaned raw flight data for analysis.
- Converted text-based duration values into numerical minutes for easier calculations.
- Extracted departure and arrival times into separate columns.
- Improved data quality to support accurate reporting and business analysis.
- Answered multiple business-oriented questions using SQL queries.

## 📁 Project Structure

```text
airline-flights-analysis/
│
├── README.md
├── airline_flights_analysis.sql
├── raw_flights_data.xlsx
├── cleaned_flights_data.csv
└── screenshots/
```

## 📸 Screenshots

Project screenshots will be added to demonstrate:

- Data Cleaning
- SQL Query Execution
- Business Query Results
- Final Outputs

## 🚀 Future Improvements

The following enhancements can be added in future versions of this project:

- Develop an interactive Power BI dashboard using the cleaned dataset.
- Perform advanced SQL analysis using Window Functions and Common Table Expressions (CTEs).
- Build a Python-based Exploratory Data Analysis (EDA) notebook.
- Create visualizations to identify flight trends and performance patterns.
- Optimize SQL queries for improved performance.

## 📝 Conclusion

This project demonstrates an end-to-end SQL workflow, starting from raw data cleaning and transformation to business analysis.

It highlights practical SQL skills, including string manipulation, temporal data handling, data validation, and analytical query writing. The project reflects the type of SQL tasks commonly performed by Data Analysts while working with real-world datasets.