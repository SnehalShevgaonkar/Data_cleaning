# Data Cleaning SQL Project

## Overview
This project demonstrates a complete SQL-based data cleaning workflow for an e-commerce-style orders dataset. The workflow includes:

- Creating a database and staging/cleaned tables
- Detecting duplicate records
- Handling missing values and invalid email addresses
- Standardizing city and date formats
- Correcting negative or null monetary values
- Converting cleaned data into more appropriate data types

The SQL logic is organized across these files:

- [SqlQueries/database_creation.sql](SqlQueries/database_creation.sql)
- [SqlQueries/table_creation.sql](SqlQueries/table_creation.sql)
- [SqlQueries/Queries.sql](SqlQueries/Queries.sql)

## Database
The project uses the database:

- `cleaning_project_1`

## Schema Overview

```mermaid
erDiagram
    ORDERS_RAW ||--o{ ORDERS_CLEANED : "source data"

    ORDERS_RAW {
        varchar order_id
        varchar customer_name
        varchar email
        varchar city
        varchar order_date
        varchar amount
    }

    ORDERS_CLEANED {
        int order_id PK
        varchar customer_name
        varchar email
        varchar city
        date order_date
        int amount
    }
```

## Tables

### 1. orders_raw
This table stores the raw imported orders data before any cleaning is applied.

| Column | Data Type | Nullable | Primary Key | Description |
|---|---|---:|---|---|
| order_id | varchar(20) | Yes | No | Unique order identifier as imported |
| customer_name | varchar(50) | Yes | No | Customer's full name |
| email | varchar(50) | Yes | No | Customer email address |
| city | varchar(50) | Yes | No | City name as provided in the source data |
| order_date | varchar(50) | Yes | No | Raw date string from the source data |
| amount | varchar(20) | Yes | No | Raw order amount stored as text |

#### Relationships
- No foreign keys defined
- Serves as the source table for `orders_cleaned`

---

### 2. orders_cleaned
This table stores the cleaned version of the orders data after duplicate removal, null handling, formatting fixes, and type conversion.

| Column | Data Type | Nullable | Primary Key | Description |
|---|---|---|---|---|
| order_id | int | No | Yes | Cleaned numeric order identifier |
| customer_name | varchar(100) | Yes | No | Standardized customer name |
| email | varchar(100) | Yes | No | Standardized email address |
| city | varchar(100) | Yes | No | Cleaned city name |
| order_date | date | Yes | No | Standardized date value |
| amount | int | Yes | No | Cleaned numeric order amount |

#### Relationships
- No foreign keys defined
- Derived from `orders_raw` after cleaning operations

---

## Data Cleaning Workflow
The SQL script performs these cleaning steps:

1. Detect duplicate rows based on core values
2. Remove duplicate records while retaining the earliest `order_id`
3. Identify and fill missing email addresses
4. Correct invalid email values
5. Trim extra whitespace from customer names and city names
6. Standardize city spelling issues
7. Normalize dates into a consistent format
8. Replace missing dates with a default value
9. Convert negative amounts to positive values
10. Replace null amounts with `0`
11. Alter the table schema to use more appropriate data types

## Source Dataset
The raw data comes from:

- [Data/Raw_data/data_cleaninig_project_raw_dataset.csv](Data/Raw_data/data_cleaninig_project_raw_dataset.csv)

This file includes sample orders with issues such as:

- Duplicate rows
- Missing email values
- Invalid email formats
- Spelling inconsistencies in city names
- Mixed date formats
- Negative or null amounts

## Notes
- The current schema contains only the two tables above.
- There are no explicit foreign key relationships in the project yet.
- The cleaned table is intended to be the main analysis table for reporting and downstream queries.


